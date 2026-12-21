import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/utils/date_time_helper.dart';

class PageFrame extends StatelessWidget {
  final List<String> breadcrumb;
  final Widget child;
  final List<Widget>? actions;

  const PageFrame({
    super.key,
    required this.breadcrumb,
    required this.child,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final trailingActions = actions ?? const <Widget>[];

    return Material(
      color: AppColors.card,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                16,
                trailingActions.isEmpty ? 14 : 8,
                trailingActions.isEmpty ? 16 : 8,
                8,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        const Text(
                          'PATH',
                          style: TextStyle(
                            fontSize: 19.5,
                            fontWeight: FontWeight.bold,
                            color: AppColors.text,
                          ),
                        ),
                        for (final item in breadcrumb) ...[
                          const Icon(
                            Icons.chevron_right,
                            size: 20,
                            color: AppColors.secondaryText,
                          ),
                          Flexible(
                            child: Text(
                              item,
                              style: const TextStyle(
                                fontSize: 15.5,
                                color: AppColors.text,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (trailingActions.isNotEmpty) ...trailingActions,
                ],
              ),
            ),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}

class BackTitleRow extends StatelessWidget {
  final String title;

  const BackTitleRow({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 16, 4),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              final nav = Navigator.of(context);
              if (nav.canPop()) {
                nav.pop();
              } else {
                GoRouter.maybeOf(context)?.go('/kelas');
              }
            },
            icon: const Icon(Icons.arrow_back, color: AppColors.text),
          ),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

// Detail pages carry live controllers and callbacks. Keep them in this
// session only, with an opaque ID in browser history.
class WebDetailPages {
  static final _pages = <String, ({Widget child, String? name})>{};
  static int _nextId = 0;

  static void clear() => _pages.clear();

  static String add(
    BuildContext context,
    List<String> breadcrumb,
    Widget page,
    String? name,
  ) {
    final section = GoRouterState.of(context).uri.pathSegments.first;
    final id = '${name ?? 'halaman'}-${++_nextId}';
    final path = '/$section/detail/$id';
    if (_pages.length >= 64) _pages.remove(_pages.keys.first);
    _pages[path] = (
      name: name,
      child: Scaffold(
        backgroundColor: AppColors.card,
        body: PageFrame(breadcrumb: breadcrumb, child: page),
      ),
    );
    return path;
  }

  static Page<void> build(BuildContext context, GoRouterState state) {
    final detail = _pages[state.uri.path];
    return MaterialPage<void>(
      key: state.pageKey,
      name: detail?.name,
      child: detail?.child ?? Center(
        child: TextButton(
          onPressed: () => context.go('/beranda'),
          child: const Text('Kembali ke Beranda'),
        ),
      ),
    );
  }
}

Future<T?> openPage<T>(
  BuildContext context, {
  required List<String> breadcrumb,
  required Widget page,
  String? routeName,
}) {
  if (kIsWeb && GoRouter.maybeOf(context) != null) {
    return context.push<T>(
      WebDetailPages.add(context, breadcrumb, page, routeName),
    );
  }
  return Navigator.of(context).push<T>(
    MaterialPageRoute<T>(
      settings: RouteSettings(name: routeName),
      builder: (_) => Scaffold(
        backgroundColor: AppColors.card,
        body: PageFrame(breadcrumb: breadcrumb, child: page),
      ),
    ),
  );
}

void replacePage(
  BuildContext context, {
  required List<String> breadcrumb,
  required Widget page,
}) {
  if (kIsWeb && GoRouter.maybeOf(context) != null) {
    context.pushReplacement(WebDetailPages.add(context, breadcrumb, page, null));
    return;
  }
  Navigator.of(context).pushReplacement(
    MaterialPageRoute(
      builder: (_) => Scaffold(
        backgroundColor: AppColors.card,
        body: PageFrame(breadcrumb: breadcrumb, child: page),
      ),
    ),
  );
}

Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: AppColors.background,
      surfaceTintColor: Colors.transparent,
      elevation: AppTheme.cardElevation,
      shadowColor: AppTheme.shadowColor,
      shape: AppTheme.cardShape(radius: AppTheme.dialogRadius),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 19.5,
          fontWeight: FontWeight.w600,
          color: AppColors.text,
        ),
      ),
      content: Text(
        message,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: AppColors.secondaryText,
          fontSize: 15.5,
        ),
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        ElevatedButton(
          onPressed: () => Navigator.pop(context, false),
          style: AppTheme.softCompactButton,
          child: const Text('Tidak'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          style: AppTheme.softCompactButton,
          child: const Text('Ya'),
        ),
      ],
    ),
  );
  return result ?? false;
}

Future<void> showInfoDialog(
  BuildContext context, {
  required String title,
  required String message,
}) {
  return showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: AppColors.background,
      surfaceTintColor: Colors.transparent,
      elevation: AppTheme.cardElevation,
      shadowColor: AppTheme.shadowColor,
      shape: AppTheme.cardShape(radius: AppTheme.dialogRadius),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 19.5,
          fontWeight: FontWeight.w600,
          color: AppColors.text,
        ),
      ),
      content: Text(
        message,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: AppColors.secondaryText,
          fontSize: 15.5,
        ),
      ),
      actions: [
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          style: AppTheme.softCompactButton,
          child: const Text('Oke'),
        ),
      ],
    ),
  );
}

const _namaBulan = [
  'Januari',
  'Februari',
  'Maret',
  'April',
  'Mei',
  'Juni',
  'Juli',
  'Agustus',
  'September',
  'Oktober',
  'November',
  'Desember',
];

String formatTanggal(DateTime date) {
  final gmt7 = toGmt7(date);
  return '${gmt7.day} ${_namaBulan[gmt7.month - 1]} ${gmt7.year}';
}

String formatJam(DateTime date) {
  final gmt7 = toGmt7(date);
  final h = gmt7.hour.toString().padLeft(2, '0');
  final m = gmt7.minute.toString().padLeft(2, '0');
  return '$h.$m';
}

String formatBulanTahun(DateTime date) {
  final gmt7 = toGmt7(date);
  return '${_namaBulan[gmt7.month - 1]} ${gmt7.year}';
}
