import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoPlayerControllerX extends GetxController {
  late YoutubePlayerController youtubeController;

  final String youtubeUrl;
  final DateTime expiryTime;

  RxBool isExpired = false.obs;
  RxBool isFullScreen = false.obs;

  VideoPlayerControllerX({required this.youtubeUrl, required this.expiryTime});

  @override
  void onInit() {
    super.onInit();
    _checkExpiry();

    if (!isExpired.value) {
      final videoId = YoutubePlayer.convertUrlToId(youtubeUrl);

      youtubeController = YoutubePlayerController(
        initialVideoId: videoId!,
        flags: const YoutubePlayerFlags(
          autoPlay: true,
          mute: false,
          forceHD: true,
        ),
      );

      youtubeController.addListener(_fullscreenListener);
    }
  }

  void _fullscreenListener() {
    isFullScreen.value = youtubeController.value.isFullScreen;

    if (isFullScreen.value) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    } else {
      SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
  }

  void _checkExpiry() {
    if (DateTime.now().isAfter(expiryTime)) {
      isExpired.value = true;
    }
  }

  @override
  void onClose() {
    youtubeController.removeListener(_fullscreenListener);
    youtubeController.dispose();

    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    super.onClose();
  }
}
