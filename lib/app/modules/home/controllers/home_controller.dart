import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/remote/game_remote_datasource.dart';
import '../../../data/models/game_model.dart';
import '../../../core/services/auth_service.dart';
import '../../../routes/app_routes.dart';

class HomeController extends GetxController {
  final GameRemoteDataSource _dataSource;
  HomeController(this._dataSource);

  final games = <GameModel>[].obs;
  final filteredGames = <GameModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final selectedCategory = 'All'.obs;
  final searchController = TextEditingController();
  static const categories = ['All', 'MMORPG', 'Shooter', 'Strategy', 'Racing'];

  AuthService get auth => AuthService.to;

  @override
  void onInit() {
    super.onInit();
    fetchGames();
  }

  Future<void> fetchGames() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final data = await _dataSource.getGames();
      games.assignAll(data);
      _applyFilters();
    } catch (e) {
      errorMessage.value = 'Koneksi bermasalah. Coba muat ulang game.';
    } finally {
      isLoading.value = false;
    }
  }

  void onSearchChanged(String _) => _applyFilters();

  void selectCategory(String category) {
    selectedCategory.value = category;
    _applyFilters();
  }

  void _applyFilters() {
    final query = searchController.text.trim().toLowerCase();
    final category = selectedCategory.value.toLowerCase();
    filteredGames.assignAll(
      games.where((game) {
        final matchesQuery =
            query.isEmpty ||
            game.title.toLowerCase().contains(query) ||
            game.genre.toLowerCase().contains(query) ||
            game.platform.toLowerCase().contains(query);
        final matchesCategory =
            category == 'all' || game.genre.toLowerCase() == category;
        return matchesQuery && matchesCategory;
      }),
    );
  }

  void openDetail(GameModel game) =>
      Get.toNamed(Routes.DETAIL, arguments: game);
  void goToNotes() => auth.isLoggedIn.value
      ? Get.toNamed(Routes.NOTES)
      : Get.toNamed(Routes.LOGIN);

  Future<void> logout() async {
    await auth.logout();
    Get.offAllNamed(Routes.LOGIN);
  }
}
