import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/ui/core/responsive.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({
    super.key,
    required this.child,
    this.isAdmin = false,
    this.userRole,
  });

  final Widget child;
  final bool isAdmin;
  final String? userRole;

  static const List<({String route, String label, IconData icon})>
  _muridDestinations = [
    (route: '/beranda', label: 'Beranda', icon: Icons.home),
    (route: '/kelas', label: 'Kelas', icon: Icons.book),
    (route: '/kalender', label: 'Kalender', icon: Icons.calendar_month),
    (route: '/profil', label: 'Profil', icon: Icons.person),
  ];

  static const List<({String route, String label, IconData icon})>
  _guruDestinations = [
    (route: '/beranda', label: 'Beranda', icon: Icons.home),
    (route: '/kelas', label: 'Kelas', icon: Icons.school),
    (route: '/kalender', label: 'Kalender', icon: Icons.calendar_month),
    (route: '/profil', label: 'Profil', icon: Icons.person),
  ];

  static const List<({String route, String label, IconData icon})>
  _adminDestinations = [
    (route: '/beranda', label: 'Beranda', icon: Icons.home),
    (route: '/admin/pengguna', label: 'Guru & Murid', icon: Icons.groups),
    (route: '/kelas', label: 'Kelas', icon: Icons.book),
    (route: '/kalender', label: 'Kalender', icon: Icons.calendar_month),
    (route: '/profil', label: 'Profil', icon: Icons.person),
  ];

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  static const int _maxHistoryLength = 20;

  final List<String> _tabHistory = [];
  String? _currentTabRoute;
  bool _isNavigatingBack = false;

  List<({String route, String label, IconData icon})> get _destinations {
    if (widget.isAdmin) return LayoutScreen._adminDestinations;
    if (widget.userRole?.toLowerCase().trim() == 'guru') {
      return LayoutScreen._guruDestinations;
    }
    return LayoutScreen._muridDestinations;
  }

  String? _tabRouteForLocation(String location) {
    for (final dest in _destinations) {
      if (location == dest.route) return dest.route;
    }
    if (!widget.isAdmin && location == '/pengajar') {
      return '/kelas';
    }
    return null;
  }

  int _calculateSelectedIndex(String location) {
    final int index = _destinations.indexWhere(
      (dest) => location.startsWith(dest.route),
    );
    if (index >= 0) return index;
    if (!widget.isAdmin && location.startsWith('/pengajar')) {
      final kelasIndex = _destinations.indexWhere(
        (dest) => dest.route == '/kelas',
      );
      if (kelasIndex >= 0) return kelasIndex;
    }
    return 0;
  }

  @override
  void didUpdateWidget(covariant LayoutScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isAdmin != widget.isAdmin ||
        oldWidget.userRole != widget.userRole) {
      _tabHistory.clear();
      _currentTabRoute = null;
      _isNavigatingBack = false;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final location = GoRouterState.of(context).uri.path;
    final tabRoute = _tabRouteForLocation(location);
    if (tabRoute == null) return;

    if (_currentTabRoute == null) {
      _currentTabRoute = tabRoute;
      return;
    }

    if (tabRoute != _currentTabRoute) {
      if (_isNavigatingBack) {
        _isNavigatingBack = false;
      } else {
        if (_tabHistory.isEmpty || _tabHistory.last != _currentTabRoute) {
          _tabHistory.add(_currentTabRoute!);
          if (_tabHistory.length > _maxHistoryLength) {
            _tabHistory.removeAt(0);
          }
        }
      }
      _currentTabRoute = tabRoute;
    } else if (_isNavigatingBack) {
      _isNavigatingBack = false;
    }
  }

  bool _canSystemPop(String location) {
    final router = GoRouter.maybeOf(context);
    if (router != null && router.canPop()) return false;
    if (_tabHistory.isNotEmpty) return false;
    final tabRoute = _tabRouteForLocation(location);
    if (tabRoute != null && tabRoute != '/beranda') return false;
    return true;
  }

  void _handleBackNavigation(String location) {
    final router = GoRouter.maybeOf(context);
    if (router != null && router.canPop()) {
      router.pop();
      return;
    }
    if (_tabHistory.isNotEmpty) {
      final previous = _tabHistory.removeLast();
      _isNavigatingBack = true;
      context.go(previous);
      return;
    }
    final tabRoute = _tabRouteForLocation(location);
    if (tabRoute != null && tabRoute != '/beranda') {
      _isNavigatingBack = true;
      context.go('/beranda');
    }
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final yes = await showConfirmDialog(
      context,
      title: 'Keluar',
      message: 'Apakah Anda yakin ingin keluar dari akun?',
    );
    if (!yes || !context.mounted) return;
    final onLogout = widget.onLogout;
    if (onLogout != null) {
      await onLogout();
    } else {
      GoRouter.maybeOf(context)?.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final selectedIndex = _calculateSelectedIndex(location);
    final hasFiveTabs = _destinations.length >= 5;

    return PopScope(
      canPop: _canSystemPop(location),
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _handleBackNavigation(location);
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          if (width < ResponsiveBreakpoints.compact) {
            final isNarrow = width < ResponsiveBreakpoints.narrow;
            return Scaffold(
              body: widget.child,
              bottomNavigationBar: MediaQuery.withClampedTextScaling(
                maxScaleFactor: hasFiveTabs ? 1.15 : 1.25,
                child: BottomNavigationBar(
                  type: BottomNavigationBarType.fixed,
                  currentIndex: selectedIndex,
                  onTap: (index) {
                    if (widget.isAdmin && index == _destinations.length) {
                      _confirmLogout(context);
                      return;
                    }
                    context.go(_destinations[index].route);
                  },
                  selectedItemColor: AppColors.color1,
                  unselectedItemColor: AppColors.secondaryText,
<<<<<<< HEAD
                  selectedFontSize: isNarrow
                      ? (hasFiveTabs ? 11.5 : 12.5)
                      : (hasFiveTabs ? 12.5 : 13.5),
                  unselectedFontSize: isNarrow
                      ? (hasFiveTabs ? 11 : 12)
                      : (hasFiveTabs ? 12 : 13),
                  iconSize: isNarrow ? (hasFiveTabs ? 20 : 22) : 24,
=======
                  selectedFontSize: isNarrow ? 11.5 : 12.5,
                  unselectedFontSize: isNarrow ? 11 : 12,
                  iconSize: isNarrow ? 22 : 24,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                  items: [
                    for (final dest in _destinations)
                      BottomNavigationBarItem(
                        label: dest.label,
                        icon: Icon(dest.icon),
                      ),
                    if (widget.isAdmin)
                      const BottomNavigationBarItem(
                        label: 'Keluar',
                        tooltip: 'Keluar',
                        icon: Icon(
                          Icons.logout,
                          key: Key('admin_navbar_logout_button'),
                          color: AppColors.error,
                        ),
                      ),
                  ],
                ),
              ),
            );
          }

          final extended = width >= ResponsiveBreakpoints.expanded;
<<<<<<< HEAD
          final minRailHeight = math.max(
            extended ? 360.0 : 440.0,
            _destinations.length * (extended ? 68.0 : 88.0),
          );
=======
          final minRailHeight = extended ? 360.0 : 440.0;
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe

          return Scaffold(
            body: Row(
              children: [
                SafeArea(
                  right: false,
                  child: LayoutBuilder(
                    builder: (context, railConstraints) {
                      return SingleChildScrollView(
                        child: SizedBox(
                          height: math.max(
                            railConstraints.maxHeight,
                            minRailHeight,
                          ),
                          child: NavigationRail(
                            extended: extended,
                            labelType: extended
                                ? NavigationRailLabelType.none
                                : NavigationRailLabelType.all,
                            backgroundColor: AppColors.card,
                            selectedIndex: selectedIndex,
                            onDestinationSelected: (index) =>
                                context.go(_destinations[index].route),
                            selectedIconTheme: const IconThemeData(
                              color: AppColors.color1,
                            ),
                            unselectedIconTheme: const IconThemeData(
                              color: AppColors.secondaryText,
                            ),
                            selectedLabelTextStyle: TextStyle(
<<<<<<< HEAD
                              fontSize: extended ? 15.5 : 13.5,
=======
                              fontSize: extended ? 14 : 12.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                              color: AppColors.color1,
                              fontWeight: FontWeight.w600,
                            ),
                            unselectedLabelTextStyle: TextStyle(
<<<<<<< HEAD
                              fontSize: extended ? 15.5 : 13.5,
=======
                              fontSize: extended ? 14 : 12.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                              color: AppColors.secondaryText,
                            ),
                            destinations: [
                              for (final dest in _destinations)
                                NavigationRailDestination(
                                  icon: Icon(dest.icon),
                                  label: Text(dest.label),
                                ),
                            ],
                            trailing: widget.isAdmin
                                ? Expanded(
                                    child: Align(
                                      alignment: Alignment.bottomCenter,
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 16,
                                        ),
                                        child: extended
                                            ? Tooltip(
                                                message: 'Keluar',
                                                child: TextButton.icon(
                                                  key: const Key(
                                                    'admin_navbar_logout_button',
                                                  ),
                                                  onPressed: () =>
                                                      _confirmLogout(context),
                                                  icon: const Icon(
                                                    Icons.logout,
                                                    size: 20,
                                                    color: AppColors.error,
                                                  ),
                                                  label: const Text(
                                                    'Keluar',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      color: AppColors.error,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                              )
                                            : IconButton(
                                                key: const Key(
                                                  'admin_navbar_logout_button',
                                                ),
                                                onPressed: () =>
                                                    _confirmLogout(context),
                                                tooltip: 'Keluar',
                                                icon: const Icon(
                                                  Icons.logout,
                                                  color: AppColors.error,
                                                ),
                                              ),
                                      ),
                                    ),
                                  )
                                : null,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const VerticalDivider(
                  width: 1,
                  thickness: 1,
                  color: Colors.black12,
                ),
                Expanded(child: widget.child),
              ],
            ),
          );
        },
      ),
    );
  }
}
