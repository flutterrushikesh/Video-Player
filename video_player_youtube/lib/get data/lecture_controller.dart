import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:video_player_youtube/get%20data/lecture_model.dart';

class LecturesController extends GetxController {
  RxBool isLoading = true.obs;
  RxList<LectureModel> lecturesList = <LectureModel>[].obs;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  void onInit() {
    super.onInit();
    fetchLectures();
  }

  void fetchLectures() async {
    try {
      isLoading(true);

      final querySnapshot = await _firestore
          .collection('courses')
          .doc('Python Backend')
          .collection('lectures')
          .get();

      lecturesList.clear();

      for (var doc in querySnapshot.docs) {
        lecturesList.add(LectureModel.fromDoc(doc.id, doc.data()));
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }
}
