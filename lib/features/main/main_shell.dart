import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_assets.dart';
import '../../core/widgets/tab_navigator.dart';
import '../home/beranda/beranda_page.dart';
import '../kelas/kelas_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  // Satu "kunci" per menu, supaya tumpukan halamannya bisa dikontrol
  final List<GlobalKey<NavigatorState>> _navKeys = List.generate(
    5,
    (_) => GlobalKey<NavigatorState>(),
  );

  // Urutan harus sama dengan AppAssets.navItems.
  // rootTitle = teks breadcrumb halaman awal tiap menu.
  late final List<Widget> _pages = [
    TabNavigator(
      navigatorKey: _navKeys[0],
      rootTitle: 'Beranda',
      rootPage: const BerandaPage(),
    ),
    TabNavigator(
      navigatorKey: _navKeys[1],
      rootTitle: 'Pengajar',
      rootPage: const Center(child: Text('Pengajar')), // sementara
    ),
    TabNavigator(
      navigatorKey: _navKeys[2],
      rootTitle: 'Kelas',
      rootPage: const KelasPage(),
    ),
    TabNavigator(
      navigatorKey: _navKeys[3],
      rootTitle: 'Kalender',
      rootPage: const Center(child: Text('Kalender')), // sementara
    ),
    TabNavigator(
      navigatorKey: _navKeys[4],
      rootTitle: 'Profil',
      rootPage: const Center(child: Text('Profil')), // sementara
    ),
  ];

  // Tombol kembali di HP
  void _handleBack() {
    final nav = _navKeys[_index].currentState;
    if (nav != null && nav.canPop()) {
      nav.pop(); // mundur satu halaman di dalam menu yang aktif
    } else if (_index != 0) {
      setState(() => _index = 0); // dari halaman awal menu lain: ke Beranda
    } else {
      SystemNavigator.pop(); // dari Beranda: keluar aplikasi
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _handleBack();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: IndexedStack(index: _index, children: _pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          backgroundColor: Colors.white,
          indicatorColor: Colors.transparent,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
          destinations: AppAssets.navItems
              .map(
                (item) => NavigationDestination(
                  icon: _navIcon(item.inactive),
                  selectedIcon: _navIcon(item.active),
                  label: item.label,
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  Widget _navIcon(String path) {
    return Image.asset(
      path,
      width: 26,
      height: 26,
      errorBuilder: (_, __, ___) =>
          const Icon(Icons.image_not_supported_outlined),
    );
  }
}
