import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:rickandmortycharacterslistsa/core/di.dart';
import 'package:rickandmortycharacterslistsa/domain/controllers/utils/bottom_nav_controller.dart';
import 'package:rickandmortycharacterslistsa/domain/controllers/favorite/favorite_controller.dart';
import 'package:rickandmortycharacterslistsa/presentation/navigation/routes/initial_routes.dart';

class HostScreen extends StatefulWidget {
  final Widget displayedScreen;

  const HostScreen({super.key, required this.displayedScreen});

  @override
  State<HostScreen> createState() => _HostScreenState();
}

class _HostScreenState extends State<HostScreen> {
  final _bottomNavController = DI.get<BottomNavController>();
  final _favoriteController = Get.find<FavoriteController>();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: widget.displayedScreen,
      bottomNavigationBar: Obx(
        () => _buildEnhancedBottomNavigationBar(context),
      ),
      backgroundColor: colorScheme.background,
    );
  }

  Widget _buildEnhancedBottomNavigationBar(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
        border: Border(
          top: BorderSide(
            color: colorScheme.outline.withOpacity(0.2),
            width: 1,
          ),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: _bottomNavController.currentIndex.value,
        onTap: _onTabTapped,
        backgroundColor: Colors.transparent,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurface.withOpacity(0.6),
        selectedLabelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: colorScheme.primary,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 12,
          color: colorScheme.onSurface.withOpacity(0.6),
        ),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: [
          _buildNavigationItem(
            context: context,
            index: 0,
            icon: Icons.people_outline,
            activeIcon: Icons.people,
            label: 'Персонажи',
          ),
          _buildNavigationItem(
            context: context,
            index: 1,
            icon: Icons.star_border_outlined,
            activeIcon: Icons.star,
            label: 'Избранные',
            withBadge: true,
          ),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildNavigationItem({
    required BuildContext context,
    required int index,
    required IconData icon,
    required IconData activeIcon,
    required String label,
    bool withBadge = false,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final isSelected = _bottomNavController.currentIndex.value == index;

    Widget iconWidget = Icon(
      isSelected ? activeIcon : icon,
      color: isSelected
          ? colorScheme.primary
          : colorScheme.onSurface.withOpacity(0.6),
      size: 24,
    );

    if (withBadge && _favoriteController.favoritesCount > 0) {
      iconWidget = Badge(
        isLabelVisible: _favoriteController.favoritesCount > 0,
        label: Text(
          _favoriteController.favoritesCount > 99
              ? '99+'
              : _favoriteController.favoritesCount.toString(),
          style: const TextStyle(
            fontSize: 8,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: colorScheme.secondary,
        smallSize: 16,
        child: iconWidget,
      );
    }

    return BottomNavigationBarItem(
      icon: iconWidget,
      label: label,
      tooltip: label,
    );
  }

  void _onTabTapped(int index) {
    _bottomNavController.changeTab(index);

    switch (index) {
      case 0:
        context.go(InitialRouteNames.home(HostScreenPageTabs.characters));
        break;
      case 1:
        context.go(InitialRouteNames.home(HostScreenPageTabs.favorite));
        break;
    }
  }
}
