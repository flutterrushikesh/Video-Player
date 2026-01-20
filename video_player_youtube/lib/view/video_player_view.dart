import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player_youtube/controller/video_player_controller.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoPlayerView extends StatelessWidget {
  final String youtubeUrl;
  final DateTime expiryTime;

  const VideoPlayerView({
    super.key,
    required this.youtubeUrl,
    required this.expiryTime,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
      VideoPlayerControllerX(youtubeUrl: youtubeUrl, expiryTime: expiryTime),
    );

    return Obx(() {
      final isLandscape =
          MediaQuery.of(context).orientation == Orientation.landscape;

      return Scaffold(
        backgroundColor: Colors.white,
        appBar: isLandscape
            ? null
            : AppBar(
                title: const Text("Lecture Video"),
                backgroundColor: Colors.white,
              ),
        body: controller.isExpired.value
            ? const Center(
                child: Text(
                  "⏰ Lecture Expired",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              )
            : isLandscape
            // 🔥 LANDSCAPE = TRUE FULL SCREEN
            ? SizedBox.expand(
                child: YoutubePlayer(
                  controller: controller.youtubeController,
                  showVideoProgressIndicator: true,
                  progressIndicatorColor: Colors.red,
                ),
              )
            // ✅ PORTRAIT = APPBAR खाली PROPER
            : AspectRatio(
                aspectRatio: 16 / 9,
                child: YoutubePlayer(
                  controller: controller.youtubeController,
                  showVideoProgressIndicator: true,
                  progressIndicatorColor: Colors.red,
                ),
              ),
      );
    });
  }
}
