import 'package:flutter/material.dart';
import 'page_frame.dart';

/// Satu menu navbar = satu tumpukan halaman sendiri.
class TabNavigator extends StatelessWidget {
  final GlobalKey<NavigatorState>? navigatorKey;
  final String rootTitle; // teks breadcrumb halaman awal, contoh: 'Kelas'
  final Widget rootPage; // halaman awal menu ini

  const TabNavigator({
    super.key,
    this.navigatorKey,
    required this.rootTitle,
    required this.rootPage,
  });

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      onGenerateRoute: (settings) => MaterialPageRoute(
        settings: settings,
        builder: (_) => PageFrame(breadcrumb: [rootTitle], child: rootPage),
      ),
    );
  }
}
