import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class BottomNav extends StatefulWidget {
  final String currentRoute;
  
  const BottomNav({
    super.key,
    required this.currentRoute,
  });

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _updateCurrentIndex();
  }

  @override
  void didUpdateWidget(BottomNav oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentRoute != widget.currentRoute) {
      _updateCurrentIndex();
    }
  }

  void _updateCurrentIndex() {
    final route = widget.currentRoute;
    if (route.startsWith('/home')) {
      _currentIndex = 0;
    } else if (route.startsWith('/sports')) {
      _currentIndex = 1;
    } else if (route.startsWith('/upcoming')) {
      _currentIndex = 2;
    } else if (route.startsWith('/bonus')) {
      _currentIndex = 3;
    } else if (route.startsWith('/settings')) {
      _currentIndex = 4;
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/sports');
        break;
      case 2:
        context.go('/upcoming');
        break;
      case 3:
        context.go('/bonus');
        break;
      case 4:
        context.go('/settings');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).bottomNavigationBarTheme.backgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 0,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          items: [
            _buildNavItem(
              icon: Icons.home,
              label: 'Home',
              index: 0,
            ),
            _buildNavItem(
              icon: Icons.sports_soccer,
              label: 'Sports',
              index: 1,
            ),
            _buildNavItem(
              icon: Icons.schedule,
              label: 'Upcoming',
              index: 2,
            ),
            _buildNavItem(
              icon: Icons.card_giftcard,
              label: 'Bonus',
              index: 3,
              hasNotification: true,
            ),
            _buildNavItem(
              icon: Icons.settings,
              label: 'Settings',
              index: 4,
            ),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
    bool hasNotification = false,
  }) {
    final isSelected = _currentIndex == index;
    
    return BottomNavigationBarItem(
      icon: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected
                  ? Theme.of(context).colorScheme.secondary.withOpacity(0.2)
                  : Colors.transparent,
            ),
            child: Icon(
              icon,
              size: 24,
              color: isSelected
                  ? Theme.of(context).colorScheme.secondary
                  : Theme.of(context).bottomNavigationBarTheme.unselectedItemColor,
            )
                .animate(
                  target: isSelected ? 1 : 0,
                )
                .scale(
                  duration: 200.ms,
                  begin: const Offset(1, 1),
                  end: const Offset(1.1, 1.1),
                  curve: Curves.easeOut,
                ),
          ),
          
          if (hasNotification)
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).colorScheme.error,
                ),
              )
                  .animate(
                    onPlay: (controller) => controller.repeat(),
                  )
                  .scale(
                    duration: 1000.ms,
                    begin: const Offset(1, 1),
                    end: const Offset(1.3, 1.3),
                    curve: Curves.easeInOut,
                  )
                  .then()
                  .scale(
                    duration: 1000.ms,
                    begin: const Offset(1.3, 1.3),
                    end: const Offset(1, 1),
                    curve: Curves.easeInOut,
                  ),
            ),
        ],
      ),
      label: label,
    );
  }
}