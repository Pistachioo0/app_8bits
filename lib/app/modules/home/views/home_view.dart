import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/pixel_background.dart';
import '../../../core/widgets/pixel_gamepad_icon.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return PixelBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: AppTheme.primaryNeon.withValues(alpha: 0.12),
                            border: Border.all(
                              color: AppTheme.primaryNeon.withValues(
                                alpha: 0.55,
                              ),
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Center(
                            child: PixelGamepadIcon(height: 22),
                          ),
                        ),
                        const SizedBox(width: 11),
                        Text(
                          '8bits',
                          style: AppTheme.pixelFont.copyWith(
                            color: Colors.white,
                            fontSize: 15,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          tooltip: 'Akun',
                          onPressed: _openAccount,
                          icon: const Icon(Icons.account_circle_outlined),
                          color: AppTheme.textMuted,
                        ),
                      ],
                    ),
                    const SizedBox(height: 27),
                    Text(
                      'YOUR NEXT\nADVENTURE',
                      style: AppTheme.pixelFont.copyWith(
                        color: Colors.white,
                        fontSize: 15,
                        height: 1.8,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Temukan dunia game favoritmu.',
                      style: AppTheme.regularFont.copyWith(
                        color: AppTheme.textMuted,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: controller.searchController,
                      onChanged: controller.onSearchChanged,
                      textInputAction: TextInputAction.search,
                      decoration: const InputDecoration(
                        hintText: 'Cari game, genre, platform...',
                        prefixIcon: Icon(Icons.search),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      height: 38,
                      child: Obx(() {
                        final selectedCategory =
                            controller.selectedCategory.value;
                        return ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: HomeController.categories.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final category = HomeController.categories[index];
                            final selected = selectedCategory == category;
                            return ChoiceChip(
                              label: Text(category),
                              selected: selected,
                              onSelected: (_) =>
                                  controller.selectCategory(category),
                              backgroundColor: AppTheme.cardDark,
                              selectedColor: AppTheme.primaryNeon,
                              side: BorderSide(
                                color: selected
                                    ? AppTheme.primaryNeon
                                    : AppTheme.outline,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                              labelStyle: AppTheme.regularFont.copyWith(
                                color: selected
                                    ? AppTheme.bgDark
                                    : Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                              showCheckmark: false,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                              ),
                            );
                          },
                        );
                      }),
                    ),
                    const SizedBox(height: 19),
                    Row(
                      children: [
                        Text(
                          'EXPLORE GAMES',
                          style: AppTheme.pixelFont.copyWith(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                        ),
                        const Spacer(),
                        Obx(
                          () => Text(
                            '${controller.filteredGames.length} GAMES',
                            style: AppTheme.regularFont.copyWith(
                              color: AppTheme.textMuted,
                              fontSize: 10,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Obx(() {
              if (controller.isLoading.value) {
                return const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppTheme.primaryNeon,
                    ),
                  ),
                );
              }
              if (controller.errorMessage.value.isNotEmpty) {
                return SliverFillRemaining(
                  hasScrollBody: false,
                  child: _EmptyState(
                    icon: Icons.cloud_off_outlined,
                    title: 'Koneksi terputus',
                    message: controller.errorMessage.value,
                    action: TextButton.icon(
                      onPressed: controller.fetchGames,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Coba lagi'),
                    ),
                  ),
                );
              }
              if (controller.filteredGames.isEmpty) {
                return SliverFillRemaining(
                  hasScrollBody: false,
                  child: _EmptyState(
                    icon: Icons.search_off,
                    title: 'Game tidak ditemukan',
                    message: 'Coba kata kunci atau genre lain.',
                  ),
                );
              }

              return SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 220,
                    mainAxisExtent: 245,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final game = controller.filteredGames[index];
                    return Semantics(
                      button: true,
                      label: 'Detail ${game.title}',
                      child: InkWell(
                        onTap: () => controller.openDetail(game),
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppTheme.cardDark,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppTheme.outline),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Image.network(
                                      game.thumbnail,
                                      fit: BoxFit.cover,
                                      webHtmlElementStrategy:
                                          WebHtmlElementStrategy.prefer,
                                      errorBuilder: (_, _, _) =>
                                          const _GameImageFallback(),
                                    ),
                                    Positioned(
                                      left: 8,
                                      top: 8,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 7,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppTheme.bgDark.withValues(
                                            alpha: 0.88,
                                          ),
                                          border: Border.all(
                                            color: AppTheme.primaryNeon
                                                .withValues(alpha: 0.65),
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            4,
                                          ),
                                        ),
                                        child: Text(
                                          game.genre.toUpperCase(),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: AppTheme.pixelFont.copyWith(
                                            color: AppTheme.primaryNeon,
                                            fontSize: 7,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  10,
                                  9,
                                  10,
                                  10,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      game.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTheme.regularFont.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.devices,
                                          size: 13,
                                          color: AppTheme.textMuted,
                                        ),
                                        const SizedBox(width: 5),
                                        Expanded(
                                          child: Text(
                                            game.platform,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: AppTheme.regularFont
                                                .copyWith(
                                                  color: AppTheme.textMuted,
                                                  fontSize: 10,
                                                ),
                                          ),
                                        ),
                                        const Icon(
                                          Icons.arrow_forward,
                                          size: 14,
                                          color: AppTheme.primaryNeon,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }, childCount: controller.filteredGames.length),
                ),
              );
            }),
          ],
        ),
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: AppTheme.bgDark,
            border: Border(top: BorderSide(color: AppTheme.outline)),
          ),
          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: AppTheme.primaryNeon,
            unselectedItemColor: AppTheme.textMuted,
            type: BottomNavigationBarType.fixed,
            currentIndex: 0,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.explore_outlined),
                activeIcon: Icon(Icons.explore),
                label: 'Jelajah',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.bookmark_border),
                activeIcon: Icon(Icons.bookmark),
                label: 'Library',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: 'Akun',
              ),
            ],
            onTap: (index) {
              if (index == 1) controller.goToNotes();
              if (index == 2) _openAccount();
            },
          ),
        ),
      ),
    );
  }

  void _openAccount() {
    if (!controller.auth.isLoggedIn.value) {
      Get.toNamed('/login');
      return;
    }

    final email = controller.auth.currentUserEmail.value;
    final playerName = email.split('@').first;

    Get.dialog<void>(
      Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 380),
          decoration: BoxDecoration(
            color: AppTheme.cardDark,
            border: Border.all(color: AppTheme.primaryNeon, width: 2),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryNeon.withValues(alpha: 0.12),
                blurRadius: 28,
                spreadRadius: 2,
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 16, 12, 20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF253B5B), AppTheme.cardDark],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'PLAYER CARD',
                          style: AppTheme.pixelFont.copyWith(
                            color: AppTheme.primaryNeon,
                            fontSize: 9,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          tooltip: 'Tutup',
                          visualDensity: VisualDensity.compact,
                          onPressed: Get.back,
                          icon: const Icon(Icons.close, size: 19),
                        ),
                      ],
                    ),
                    const SizedBox(height: 13),
                    Row(
                      children: [
                        Container(
                          width: 62,
                          height: 62,
                          decoration: BoxDecoration(
                            color: AppTheme.primaryNeon.withValues(alpha: 0.12),
                            border: Border.all(
                              color: AppTheme.primaryNeon,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              playerName.isEmpty
                                  ? '8'
                                  : playerName[0].toUpperCase(),
                              style: AppTheme.pixelFont.copyWith(
                                color: AppTheme.primaryNeon,
                                fontSize: 23,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                playerName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTheme.regularFont.copyWith(
                                  color: Colors.white,
                                  fontSize: 19,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                email,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTheme.regularFont.copyWith(
                                  color: AppTheme.textMuted,
                                  fontSize: 11,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Container(
                                    width: 7,
                                    height: 7,
                                    decoration: const BoxDecoration(
                                      color: AppTheme.primaryNeon,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    'PLAYER AKTIF',
                                    style: AppTheme.pixelFont.copyWith(
                                      color: AppTheme.primaryNeon,
                                      fontSize: 7,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 15, 18, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PETUALANGANMU DIMULAI DI SINI',
                      style: AppTheme.regularFont.copyWith(
                        color: AppTheme.textMuted,
                        fontSize: 10,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        const Icon(
                          Icons.bookmark_added_outlined,
                          color: AppTheme.primaryNeon,
                          size: 18,
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: Text(
                            'Simpan game favorit dan catatanmu di Library.',
                            style: AppTheme.regularFont.copyWith(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: Get.back,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: AppTheme.outline),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            child: const Text('TUTUP'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: controller.logout,
                            icon: const Icon(Icons.logout, size: 16),
                            label: const Text('KELUAR'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFB95055),
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: Color(0xFFE78383)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 42, color: AppTheme.primaryNeon),
            const SizedBox(height: 14),
            Text(
              title,
              style: AppTheme.regularFont.copyWith(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTheme.regularFont.copyWith(
                color: AppTheme.textMuted,
                fontSize: 12,
              ),
            ),
            if (action != null) ...[const SizedBox(height: 12), action!],
          ],
        ),
      ),
    );
  }
}

class _GameImageFallback extends StatelessWidget {
  const _GameImageFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.cardLight,
      child: const Center(
        child: Icon(
          Icons.sports_esports,
          color: AppTheme.primaryNeon,
          size: 38,
        ),
      ),
    );
  }
}
