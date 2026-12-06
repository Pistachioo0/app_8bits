import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../data/models/game_model.dart';
import '../../../data/models/note_model.dart';
import '../../../core/services/auth_service.dart';

class DetailController extends GetxController {
  final GameModel game = Get.arguments as GameModel;
  final noteController = TextEditingController();
  final isLoading = false.obs;
  AuthService get auth => AuthService.to;

  Future<void> saveNote() async {
    if (noteController.text.trim().isEmpty) {
      Get.snackbar('ERROR', 'Catatan tidak boleh kosong', backgroundColor: Colors.redAccent, colorText: Colors.white);
      return;
    }
    
    if (!auth.isLoggedIn.value) {
      Get.snackbar('AKSES DIBATASI', 'Login dulu untuk menyimpan', backgroundColor: Colors.redAccent, colorText: Colors.white);
      Get.toNamed('/login');
      return;
    }

    isLoading.value = true;
    try {
      final user = FirebaseAuth.instance.currentUser;
      final note = NoteModel(
        id: '',
        userId: user!.uid,
        gameId: game.id,
        gameTitle: game.title,
        gameImage: game.thumbnail,
        personalNote: noteController.text.trim(),
        createdAt: DateTime.now(),
      );
      await FirebaseFirestore.instance.collection('notes').add(note.toMap());
      Get.back();
      Get.snackbar('SUKSES', 'Game disimpan ke catatan!', backgroundColor: const Color(0xFF39FF14), colorText: Colors.black);
    } catch (e) {
      Get.snackbar('GAGAL', 'Terjadi kesalahan sistem', backgroundColor: Colors.redAccent, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}
