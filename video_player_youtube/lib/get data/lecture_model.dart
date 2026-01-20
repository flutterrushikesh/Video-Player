import 'dart:developer';

class LectureModel {
  final String title;

  final String videoUrl;

  LectureModel({required this.title, required this.videoUrl});

  factory LectureModel.fromDoc(String id, Map<String, dynamic> map) {
    log(
      "title: ${map['lectureName'] ?? ''},  videoUrl: ${map['videoLink'] ?? ''}",
    );
    return LectureModel(
      title: map['lectureName'] ?? '',

      videoUrl: map['videoLink'] ?? '',
    );
  }
}
