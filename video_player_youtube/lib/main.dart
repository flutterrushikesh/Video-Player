import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player_youtube/firebase_options.dart';
import 'package:video_player_youtube/get%20data/lecture_view.dart';
// import 'package:video_player_youtube/view/video_player_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: LecturesView(
        // youtubeUrl: 'https://youtu.be/GX9x62kFsVU?si=ifdTAZBv71wfiwgq',
        // expiryTime: DateTime.now().add(const Duration(hours: 1)),
      ),
    );
  }
}
