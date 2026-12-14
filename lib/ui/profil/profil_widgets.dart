import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/ui/core/page_frame.dart';
import 'package:path_mobile/ui/core/responsive.dart';
import 'package:path_mobile/ui/profil/bantuan_screen.dart';
import 'package:path_mobile/ui/profil/profil_controller.dart';

class ProfilHeader extends StatelessWidget {
  final String title;
  final bool showBack;
  final bool showHelp;
  final VoidCallback? onLogout;
  final double horizontalPadding;
  final ProfilController? controller;

  const ProfilHeader({
    super.key,
    this.title = 'Profil',
    this.showBack = false,
    this.showHelp = true,
    this.onLogout,
    this.horizontalPadding = 16,
    this.controller,
  });

  void _handleBack(BuildContext context) {
    final router = GoRouter.maybeOf(context);
    if (router != null && router.canPop()) {
      router.pop();
      return;
    }
    final nav = Navigator.of(context);
    if (nav.canPop()) {
      nav.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final leftPad = showBack
        ? math.max(4.0, horizontalPadding - 12)
        : horizontalPadding;
    final hasActions = showHelp || onLogout != null;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < ResponsiveBreakpoints.narrow;
        final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
        final stackActions = hasActions && isNarrow && textScale >= 1.35;

        final buttonStyle = ElevatedButton.styleFrom(
          backgroundColor: AppColors.card,
          foregroundColor: AppColors.text,
          elevation: AppTheme.cardElevation,
          shadowColor: AppTheme.shadowColor,
          side: AppTheme.thinBorderSide,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          ),
          padding: EdgeInsets.symmetric(horizontal: isNarrow ? 12 : 16),
          minimumSize: const Size(0, 36),
<<<<<<< HEAD
          textStyle: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w500),
=======
          textStyle: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
        );

        final actions = hasActions
            ? Wrap(
                spacing: 8,
                runSpacing: 6,
                alignment: WrapAlignment.end,
                children: [
                  if (showHelp)
                    ElevatedButton(
                      onPressed: () => openPage(
                        context,
                        breadcrumb: const ['Profil', 'Bantuan'],
                        page: BantuanScreen(controller: controller),
                      ),
                      style: buttonStyle,
                      child: const Text('Bantuan'),
                    ),
                  if (onLogout != null)
                    ElevatedButton(
                      onPressed: onLogout,
                      style: buttonStyle,
                      child: const Text('Keluar'),
                    ),
                ],
              )
            : null;

        return Padding(
          padding: EdgeInsets.fromLTRB(leftPad, 8, horizontalPadding, 8),
          child: stackActions
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        if (showBack)
                          IconButton(
                            onPressed: () => _handleBack(context),
                            icon: const Icon(
                              Icons.arrow_back,
                              color: AppColors.text,
                            ),
                          ),
                        Expanded(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
<<<<<<< HEAD
                              fontSize: 22,
=======
                              fontSize: 20,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                              fontWeight: FontWeight.w700,
                              color: AppColors.text,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Align(alignment: Alignment.centerRight, child: actions!),
                  ],
                )
              : Row(
                  children: [
                    if (showBack)
                      IconButton(
                        onPressed: () => _handleBack(context),
                        icon: const Icon(
                          Icons.arrow_back,
                          color: AppColors.text,
                        ),
                      ),
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
<<<<<<< HEAD
                          fontSize: 22,
=======
                          fontSize: 20,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                          fontWeight: FontWeight.w700,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                    if (actions != null) ...[
                      const SizedBox(width: 8),
                      actions,
                    ],
                  ],
                ),
        );
      },
    );
  }
}

class ProfilInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const ProfilInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: AppColors.text),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
<<<<<<< HEAD
                  fontSize: 14.5,
=======
                  fontSize: 13,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondaryText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
<<<<<<< HEAD
              fontSize: 17,
=======
              fontSize: 15.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
              color: AppColors.text,
            ),
          ),
        ],
      ),
    );
  }
}
