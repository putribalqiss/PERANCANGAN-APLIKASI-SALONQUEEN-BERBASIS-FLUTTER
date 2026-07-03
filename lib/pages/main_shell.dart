import 'package:flutter/material.dart';

import '../app/app_colors.dart';
import 'booking_page.dart';
import 'customers_page.dart';
import 'dashboard_page.dart';
import 'history_page.dart';
import 'profile_page.dart';
import 'services_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int selectedIndex = 0;

  final List<_MenuItem> menus = const [
    _MenuItem(
      title: 'Dashboard',
      icon: Icons.dashboard_outlined,
      activeIcon: Icons.dashboard_rounded,
    ),
    _MenuItem(
      title: 'Services',
      icon: Icons.spa_outlined,
      activeIcon: Icons.spa_rounded,
    ),
    _MenuItem(
      title: 'Booking',
      icon: Icons.calendar_month_outlined,
      activeIcon: Icons.calendar_month_rounded,
    ),
    _MenuItem(
      title: 'Customers',
      icon: Icons.groups_outlined,
      activeIcon: Icons.groups_rounded,
    ),
    _MenuItem(
      title: 'History',
      icon: Icons.receipt_long_outlined,
      activeIcon: Icons.receipt_long_rounded,
    ),
    _MenuItem(
      title: 'Profile',
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
    ),
  ];

  final List<Widget> pages = const [
    DashboardPage(),
    ServicesPage(),
    BookingPage(),
    CustomersPage(),
    HistoryPage(),
    ProfilePage(),
  ];

  bool _isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= 920;
  }

  void _changePage(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  void _showSnack(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title akan kita upgrade nanti 🔥'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = _isDesktop(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: isDesktop ? _desktopLayout(context) : _mobileLayout(context),
      ),
      bottomNavigationBar: isDesktop ? null : _bottomNav(),
    );
  }

  Widget _desktopLayout(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -120,
          left: -110,
          child: _decorCircle(
            size: 300,
            color: AppColors.secondary.withOpacity(0.22),
          ),
        ),
        Positioned(
          top: 80,
          right: -130,
          child: _decorCircle(
            size: 280,
            color: AppColors.lavender.withOpacity(0.30),
          ),
        ),
        Column(
          children: [
            _premiumHeader(context),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sideBar(context),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 260),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeOutCubic,
                      child: pages[selectedIndex],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _mobileLayout(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 260),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeOutCubic,
      child: pages[selectedIndex],
    );
  }

  Widget _decorCircle({
    required double size,
    required Color color,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _premiumHeader(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 18, 24, 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.76),
        borderRadius: BorderRadius.circular(38),
        border: Border.all(
          color: Colors.white.withOpacity(0.90),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.07),
            blurRadius: 40,
            offset: const Offset(0, 18),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.055),
            blurRadius: 26,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Row(
        children: [
          _brandBlock(),
          const SizedBox(width: 14),
          _searchCapsule(context),
          const Spacer(),
          _menuIsland(),
          const SizedBox(width: 14),
          _adminChip(context),
        ],
      ),
    );
  }

  Widget _brandBlock() {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 18, 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.88),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  AppColors.primary,
                  AppColors.secondary,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(21),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.25),
                  blurRadius: 18,
                  offset: const Offset(0, 9),
                ),
              ],
            ),
            child: const Icon(
              Icons.content_cut_rounded,
              color: Colors.white,
              size: 27,
            ),
          ),
          const SizedBox(width: 14),
          const Text(
            'SalonQueen',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.8,
            ),
          ),
          const SizedBox(width: 5),
          const Text(
            'Web',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.textGrey,
              letterSpacing: -0.8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _searchCapsule(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(28),
      onTap: () => _showSnack(context, 'Search'),
      child: Container(
        width: 225,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.background.withOpacity(0.92),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: Colors.white.withOpacity(0.85),
          ),
        ),
        child: const Row(
          children: [
            Icon(
              Icons.search_rounded,
              color: AppColors.textGrey,
              size: 20,
            ),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Search booking...',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.textGrey,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuIsland() {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppColors.textDark,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: AppColors.textDark.withOpacity(0.14),
            blurRadius: 20,
            offset: const Offset(0, 11),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(menus.length, (index) {
          final item = menus[index];
          final isActive = selectedIndex == index;

          return Padding(
            padding: EdgeInsets.only(right: index == menus.length - 1 ? 0 : 4),
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () => _changePage(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,
                padding: EdgeInsets.symmetric(
                  horizontal: isActive ? 17 : 13,
                  vertical: 13,
                ),
                decoration: BoxDecoration(
                  color: isActive ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: isActive
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.42),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ]
                      : [],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isActive ? item.activeIcon : item.icon,
                      color: isActive
                          ? Colors.white
                          : Colors.white.withOpacity(0.72),
                      size: 18,
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      child: isActive
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const SizedBox(width: 8),
                                ConstrainedBox(
                                  constraints:
                                      const BoxConstraints(maxWidth: 95),
                                  child: Text(
                                    item.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _adminChip(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () => _changePage(5),
          child: Container(
            padding: const EdgeInsets.fromLTRB(8, 7, 15, 7),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.88),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: const Icon(
                    Icons.person_rounded,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 9),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Queen Admin',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 1),
                    Text(
                      'Salon Manager',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10,
                        color: AppColors.textGrey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () => _showSnack(context, 'Theme mode'),
          child: Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.88),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Icon(
              Icons.dark_mode_outlined,
              color: AppColors.textDark,
            ),
          ),
        ),
      ],
    );
  }

  Widget _sideBar(BuildContext context) {
    return Container(
      width: 92,
      margin: const EdgeInsets.fromLTRB(24, 8, 10, 24),
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.94),
        borderRadius: BorderRadius.circular(34),
        border: Border.all(
          color: Colors.white.withOpacity(0.90),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.055),
            blurRadius: 24,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.13),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.storefront_rounded,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 18),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: List.generate(menus.length, (index) {
                  final item = menus[index];
                  final isActive = selectedIndex == index;

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    child: Tooltip(
                      message: item.title,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(22),
                        onTap: () => _changePage(index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 230),
                          width: 58,
                          height: 58,
                          decoration: BoxDecoration(
                            color: isActive
                                ? AppColors.primary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(22),
                            boxShadow: isActive
                                ? [
                                    BoxShadow(
                                      color:
                                          AppColors.primary.withOpacity(0.28),
                                      blurRadius: 18,
                                      offset: const Offset(0, 9),
                                    ),
                                  ]
                                : [],
                          ),
                          child: Icon(
                            isActive ? item.activeIcon : item.icon,
                            color:
                                isActive ? Colors.white : AppColors.textGrey,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
          const SizedBox(height: 12),
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => _showSnack(context, 'Settings'),
            child: Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.settings_outlined,
                color: AppColors.textGrey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomNav() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Row(
        children: List.generate(menus.length, (index) {
          final item = menus[index];
          final isActive = selectedIndex == index;

          return Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(22),
              onTap: () => _changePage(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 230),
                padding: const EdgeInsets.symmetric(vertical: 11),
                decoration: BoxDecoration(
                  color: isActive
                      ? AppColors.primary.withOpacity(0.12)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isActive ? item.activeIcon : item.icon,
                      color:
                          isActive ? AppColors.primary : AppColors.textGrey,
                      size: 22,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: isActive
                            ? AppColors.primary
                            : AppColors.textGrey,
                        fontSize: 9,
                        fontWeight:
                            isActive ? FontWeight.w900 : FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _MenuItem {
  final String title;
  final IconData icon;
  final IconData activeIcon;

  const _MenuItem({
    required this.title,
    required this.icon,
    required this.activeIcon,
  });
}