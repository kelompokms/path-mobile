import 'package:flutter/material.dart';
import 'package:path_mobile/routes/router.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/utils/class_banner_helper.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.wait([
    initializeAuth(),
    ClassBannerManager.instance.initialize(),
  ]);
  runApp(const _PathHostedApp());
}

class _PathHostedApp extends StatelessWidget {
  const _PathHostedApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'PATH',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: router,
    );
  }
}
