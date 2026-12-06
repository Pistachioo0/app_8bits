import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AuthService extends GetxService {
  static AuthService get to => Get.find<AuthService>();
  FirebaseAuth? _auth;

  final isLoggedIn = false.obs;
  final currentUserEmail = ''.obs;
  String? redirectRoute;

  Future<AuthService> init() async {
    try {
      _auth = FirebaseAuth.instance;
      _auth!.authStateChanges().listen((user) {
        isLoggedIn.value = user != null;
        currentUserEmail.value = user?.email ?? '';
      });
    } catch (_) {}
    return this;
  }

  Future<void> login(String email, String password) async {
    if (_auth != null) await _auth!.signInWithEmailAndPassword(email: email.trim(), password: password);
  }

  Future<void> register(String email, String password) async {
    if (_auth != null) await _auth!.createUserWithEmailAndPassword(email: email.trim(), password: password);
  }

  Future<void> logout() async {
    if (_auth != null) await _auth!.signOut();
    redirectRoute = null;
  }

  static String mapError(Object e) {
    if (e is FirebaseAuthException) {
      switch (e.code) {
        case 'email-already-in-use': return 'Email sudah terdaftar.';
        case 'invalid-email': return 'Format email tidak valid.';
        case 'weak-password': return 'Sandi minimal 6 karakter.';
        case 'user-not-found':
        case 'invalid-credential': return 'Email atau sandi salah.';
        default: return 'Gagal: ${e.message}';
      }
    }
    return 'Terjadi kesalahan.';
  }
}
