import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/ui/core/class_banner_widgets.dart';
import 'package:path_mobile/ui/core/class_card.dart';

/// Modern hero header card for Class detail pages (Murid, Guru, and Admin).
/// Displays the class banner, clear typographic hierarchy (grade/year, title,
/// teacher/pengampu, optional description), optional class code pill, and
/// authorized action buttons (Edit Kelas / Ubah Banner / Ubah Pengampu).
class ClassDetailHeader extends StatelessWidget {
  final ClassItem classData;
  final String? baseUrl;
  final bool showCodePill;
<<<<<<< HEAD
  final VoidCallback? onCodePillTap;
=======
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
  final VoidCallback? onEditClass;
  final VoidCallback? onChangeBanner;
  final VoidCallback? onChangePengampu;
  final Widget? trailingFooterAction;

  const ClassDetailHeader({
    super.key,
    required this.classData,
    this.baseUrl,
    this.showCodePill = false,
<<<<<<< HEAD
    this.onCodePillTap,
=======
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
    this.onEditClass,
    this.onChangeBanner,
    this.onChangePengampu,
    this.trailingFooterAction,
  });

  void _copyCode(BuildContext context) {
    Clipboard.setData(ClipboardData(text: classData.code));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Kode kelas disalin')));
  }

  @override
  Widget build(BuildContext context) {
    final hasActions = onChangeBanner != null || onEditClass != null;
    final hasFooterMeta =
        (classData.teacher != null && classData.teacher!.trim().isNotEmpty) ||
        classData.description.trim().isNotEmpty ||
        onChangePengampu != null ||
        trailingFooterAction != null;

    return Card(
      elevation: AppTheme.cardElevation,
      shadowColor: AppTheme.shadowColor,
      margin: EdgeInsets.zero,
      color: AppColors.card,
      surfaceTintColor: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      shape: AppTheme.cardShape(radius: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 132),
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClassBannerView(
                    banner: classData.banner,
                    kodeKelas: classData.code,
                    fallbackIndex: classData.coverIndex,
                    baseUrl: baseUrl,
                  ),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.16),
                          Colors.black.withValues(alpha: 0.64),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 12, 14),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                if (classData.grade.trim().isNotEmpty)
                                  _HeaderGlassBadge(
                                    icon: Icons.school_outlined,
                                    label: classData.grade,
                                  ),
                                if (showCodePill &&
                                    classData.code.trim().isNotEmpty)
                                  InkWell(
<<<<<<< HEAD
                                    onTap: onCodePillTap ?? () => _copyCode(context),
=======
                                    onTap: () => _copyCode(context),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                                    borderRadius: BorderRadius.circular(20),
                                    child: _HeaderGlassBadge(
                                      icon: Icons.key_outlined,
                                      label: 'Kode: ${classData.code}',
                                      trailingIcon: Icons.copy_rounded,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          if (hasActions)
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (onChangeBanner != null)
                                  _HeaderIconButton(
                                    key: const Key('class_header_change_banner'),
                                    tooltip: 'Ubah banner kelas',
                                    icon: Icons.wallpaper_outlined,
                                    onPressed: onChangeBanner!,
                                  ),
                                if (onEditClass != null) ...[
                                  const SizedBox(width: 6),
                                  _HeaderIconButton(
                                    key: const Key('class_header_edit_kelas'),
                                    tooltip: 'Edit kelas',
                                    icon: Icons.edit_outlined,
                                    onPressed: onEditClass!,
                                  ),
                                ],
                              ],
                            ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Text(
                        classData.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
<<<<<<< HEAD
                          fontSize: 22,
=======
                          fontSize: 21,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (hasFooterMeta)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if ((classData.teacher != null &&
                          classData.teacher!.trim().isNotEmpty) ||
                      onChangePengampu != null)
                    Wrap(
                      spacing: 10,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (classData.teacher != null &&
                            classData.teacher!.trim().isNotEmpty)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.person_outline_rounded,
                                size: 18,
                                color: AppColors.color1,
                              ),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  classData.teacher!,
                                  style: const TextStyle(
<<<<<<< HEAD
                                    fontSize: 15.5,
=======
                                    fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.text,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        if (onChangePengampu != null)
                          TextButton.icon(
                            key: const Key('admin_detail_ubah_pengampu_button'),
                            onPressed: onChangePengampu,
                            icon: const Icon(Icons.edit_outlined, size: 16),
                            label: const Text('Ubah Pengampu'),
                            style: TextButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                            ),
                          ),
                      ],
                    ),
                  if (classData.description.trim().isNotEmpty) ...[
                    if (classData.teacher != null &&
                            classData.teacher!.trim().isNotEmpty ||
                        onChangePengampu != null)
                      const SizedBox(height: 8),
                    Text(
                      classData.description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
<<<<<<< HEAD
                        fontSize: 15.5,
=======
                        fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                        height: 1.45,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                  if (trailingFooterAction != null) ...[
                    const SizedBox(height: 10),
                    trailingFooterAction!,
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _HeaderGlassBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final IconData? trailingIcon;

  const _HeaderGlassBadge({
    required this.icon,
    required this.label,
    this.trailingIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.34),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.28)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
<<<<<<< HEAD
                fontSize: 14,
=======
                fontSize: 12.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          if (trailingIcon != null) ...[
            const SizedBox(width: 5),
            Icon(trailingIcon, size: 13, color: Colors.white),
          ],
        ],
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  const _HeaderIconButton({
    super.key,
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.35),
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        icon: Icon(icon, size: 20, color: Colors.white),
        constraints: const BoxConstraints(minWidth: 38, minHeight: 38),
        padding: EdgeInsets.zero,
      ),
    );
  }
}

/// Metadata badge item rendered inside [MaterialDetailHeader].
class DetailHeaderMeta {
  final IconData icon;
  final String label;
  final Color? color;

  const DetailHeaderMeta({
    required this.icon,
    required this.label,
    this.color,
  });
}

/// Clean, structured header card for Materi and Tugas detail screens with
/// clear visual hierarchy (category pill, full multi-line title, metadata row).
class MaterialDetailHeader extends StatelessWidget {
  final String categoryLabel;
  final IconData categoryIcon;
  final Color accentColor;
  final String title;
  final String? secondaryBadge;
  final List<DetailHeaderMeta> metaItems;

  const MaterialDetailHeader({
    super.key,
    required this.categoryLabel,
    required this.categoryIcon,
    this.accentColor = AppColors.color1,
    required this.title,
    this.secondaryBadge,
    this.metaItems = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accentColor.withValues(alpha: 0.22)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(categoryIcon, size: 15, color: accentColor),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        categoryLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
<<<<<<< HEAD
                          fontSize: 14,
=======
                          fontSize: 12.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                          fontWeight: FontWeight.w700,
                          color: accentColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (secondaryBadge != null && secondaryBadge!.trim().isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: Text(
                    secondaryBadge!,
                    style: const TextStyle(
<<<<<<< HEAD
                      fontSize: 14,
=======
                      fontSize: 12.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                      fontWeight: FontWeight.w500,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
<<<<<<< HEAD
              fontSize: 22,
=======
              fontSize: 20,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
              fontWeight: FontWeight.w700,
              color: AppColors.text,
              height: 1.3,
            ),
          ),
          if (metaItems.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 14,
              runSpacing: 8,
              children: [
                for (final item in metaItems)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item.icon,
                        size: 16,
                        color: item.color ?? AppColors.secondaryText,
                      ),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          item.label,
                          style: TextStyle(
<<<<<<< HEAD
                            fontSize: 14.5,
=======
                            fontSize: 13.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                            fontWeight: item.color != null
                                ? FontWeight.w600
                                : FontWeight.w400,
                            color: item.color ?? AppColors.secondaryText,
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Pins a [TabBar] or chip filter bar inside a [NestedScrollView] so the class
/// hero banner scrolls away cleanly while navigation tabs remain accessible.
class PinnedHeaderBarDelegate extends SliverPersistentHeaderDelegate {
  final double height;
  final Widget child;
  final Color backgroundColor;

  const PinnedHeaderBarDelegate({
    required this.height,
    required this.child,
    this.backgroundColor = AppColors.card,
  });

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return ColoredBox(color: backgroundColor, child: child);
  }

  @override
  bool shouldRebuild(covariant PinnedHeaderBarDelegate oldDelegate) =>
      height != oldDelegate.height ||
      backgroundColor != oldDelegate.backgroundColor ||
      child != oldDelegate.child;
}
