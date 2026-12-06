import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../data/models/note_model.dart';
import '../../../core/services/auth_service.dart';

class NotesController extends GetxController {
  final notes = <NoteModel>[].obs;
  final isLoading = true.obs;
  final db = FirebaseFirestore.instance;
  AuthService get auth => AuthService.to;

  @override
  void onInit() {
    super.onInit();
    fetchNotes();
  }

  void fetchNotes() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      isLoading.value = false;
      return;
    }

    db.collection('notes').where('userId', isEqualTo: uid).snapshots().listen((snapshot) {
      final data = snapshot.docs.map((doc) => NoteModel.fromJson(doc.data(), doc.id)).toList();
      notes.assignAll(data);
      isLoading.value = false;
    });
  }

  Future<void> deleteNote(String id) async {
    await db.collection('notes').doc(id).delete();
  }

  void logout() async {
    await auth.logout();
    Get.offAllNamed('/login');
  }
}
