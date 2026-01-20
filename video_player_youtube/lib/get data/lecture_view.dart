import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player_youtube/get%20data/lecture_controller.dart';
import 'package:video_player_youtube/view/video_player_view.dart';

class LecturesView extends StatelessWidget {
  LecturesView({super.key});

  final LecturesController controller = Get.put(LecturesController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Python Backend Lectures"),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.lecturesList.isEmpty) {
          return const Center(child: Text("No lectures available"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.lecturesList.length,
          itemBuilder: (context, index) {
            final lecture = controller.lecturesList[index];

            return Card(
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                title: Text(
                  lecture.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

                trailing: const Icon(Icons.play_circle_fill),
                onTap: () {
                  Get.to(
                    () => VideoPlayerView(
                      youtubeUrl: controller.lecturesList[index].videoUrl,
                      expiryTime: DateTime.now().add(const Duration(hours: 1)),
                    ),
                  );
                },
              ),
            );
          },
        );
      }),
    );
  }
}
