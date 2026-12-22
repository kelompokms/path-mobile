import 'package:flutter/material.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/ui/core/class_card.dart';
import 'package:path_mobile/ui/core/page_frame.dart';
import 'package:path_mobile/ui/core/responsive.dart';
import 'package:path_mobile/ui/kelas/arsip_kelas_screen.dart';
import 'package:path_mobile/ui/kelas/class_detail_screen.dart';
import 'package:path_mobile/ui/kelas/kelas_controller.dart';
import 'package:path_mobile/ui/pengajar/pengajar_controller.dart';
import 'package:path_mobile/ui/pengajar/pengajar_screen.dart';

export 'class_detail_screen.dart';
export 'kelas_items.dart';
export 'materi_detail_screen.dart';
export 'tugas_detail_screen.dart';

/// Role-aware Classes screen:
/// - Universal `guru` defaults to the `Mengajar` tab with secondary `Diikuti` tab.
/// - Universal `murid` shows enrolled classes directly, and adaptively reveals
///   a `Mendampingi` tab when promoted as a class assistant (`k.guru == true`).
class KelasScreen extends StatefulWidget {
  final KelasController controller;
  final PengajarController? pengajarController;
  final bool isGuruRole;

  const KelasScreen({
    super.key,
    required this.controller,
    this.pengajarController,
    this.isGuruRole = false,
  });

  @override
  State<KelasScreen> createState() => _KelasScreenState();
}

class _KelasScreenState extends State<KelasScreen> {
  int _selectedTab = 0;

  @override
  void initState() {
    super.initState();
    final pengajarCtrl = widget.pengajarController;
    if (pengajarCtrl != null) {
      Future<void>.microtask(() {
        if (mounted) {
          pengajarCtrl.getListKelas();
        }
      });
    }
  }

  @override
  void didUpdateWidget(covariant KelasScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final roleChanged = oldWidget.isGuruRole != widget.isGuruRole;
    final controllersChanged =
        oldWidget.controller != widget.controller ||
        oldWidget.pengajarController != widget.pengajarController;
    if (roleChanged || controllersChanged) {
      if (roleChanged) {
        setState(() => _selectedTab = 0);
      }
      Future<void>.microtask(() {
        if (!mounted) return;
        widget.controller.getListKelas();
        widget.pengajarController?.getListKelas();
      });
    }
  }

  Widget _buildModeChip({
    required String label,
    required int tabIndex,
    required Key key,
  }) {
    final active = _selectedTab == tabIndex;
    return ChoiceChip(
      key: key,
      label: Text(label),
      selected: active,
      onSelected: (_) {
        if (_selectedTab == tabIndex) return;
        setState(() => _selectedTab = tabIndex);
        if (widget.isGuruRole) {
          if (tabIndex == 0) {
            widget.pengajarController?.getListKelas();
          }
        } else {
          if (tabIndex == 1) {
            widget.pengajarController?.getListKelas();
          }
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final pengajarCtrl = widget.pengajarController;
    return ListenableBuilder(
      listenable: pengajarCtrl ?? widget.controller,
      builder: (context, _) {
        final hasAssistantClasses =
            pengajarCtrl?.listKelas.any((k) => k.guru) ?? false;
        final showTeaching =
            (widget.isGuruRole && _selectedTab == 0) ||
            (!widget.isGuruRole && hasAssistantClasses && _selectedTab == 1);
        return PageFrame(
          breadcrumb: const ['Kelas'],
          child: Column(
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  final h = responsiveHorizontalInset(
                    constraints.maxWidth,
                    maxWidth: 960,
                  );
                  return Container(
                    width: double.infinity,
                    padding: EdgeInsets.fromLTRB(h, 12, h, 4),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        if (widget.isGuruRole) ...[
                          _buildModeChip(
                            key: const Key('kelas_tab_mengajar'),
                            label: 'Mengajar',
                            tabIndex: 0,
                          ),
                          _buildModeChip(
                            key: const Key('kelas_tab_diikuti'),
                            label: 'Diikuti',
                            tabIndex: 1,
                          ),
                        ] else ...[
                          _buildModeChip(
                            key: const Key('kelas_tab_diikuti'),
                            label: 'Diikuti',
                            tabIndex: 0,
                          ),
                          if (hasAssistantClasses)
                            _buildModeChip(
                              key: const Key('kelas_tab_mendampingi'),
                              label: 'Mendampingi',
                              tabIndex: 1,
                            ),
                        ],
                        _buildModeChip(
                          key: const Key('kelas_tab_arsip'),
                          label: 'Arsip',
                          tabIndex: 2,
                        ),
                      ],
                    ),
                  );
                },
              ),
              Expanded(
                child: _selectedTab == 2
                    ? ArsipKelasSection(
                        controller: widget.controller,
                        pengajarController: pengajarCtrl,
                      )
                    : showTeaching && pengajarCtrl != null
                    ? TeachingClassesSection(
                        controller: pengajarCtrl,
                        breadcrumbRoot: 'Kelas',
                        headerTitle: widget.isGuruRole
                            ? 'Kelas Mengajar'
                            : 'Kelas Didampingi',
                        fetchOnInit: false,
                        emptyMessage: widget.isGuruRole
                            ? 'Anda belum ditugaskan mengampu kelas'
                            : 'Belum ada kelas yang Anda dampingi',
                      )
                    : RegisteredClassesSection(
                        controller: widget.controller,
                        breadcrumbRoot: 'Kelas',
                        emptyMessage: 'Anda belum bergabung kelas manapun',
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class RegisteredClassesSection extends StatefulWidget {
  final KelasController? controller;
  final String breadcrumbRoot;
  final String emptyMessage;
  final String? emptyHint;
  final VoidCallback? onAddClass;
  final Widget? listTopBar;

  const RegisteredClassesSection({
    super.key,
    this.controller,
    required this.breadcrumbRoot,
    required this.emptyMessage,
    this.emptyHint,
    this.onAddClass,
    this.listTopBar,
  });

  @override
  State<RegisteredClassesSection> createState() =>
      _RegisteredClassesSectionState();
}

class _RegisteredClassesSectionState extends State<RegisteredClassesSection> {
  bool _isJoining = false;
  final List<ClassItem> _fallbackClasses = [];

  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() {
      if (mounted) {
        widget.controller?.getListKelas();
      }
    });
  }

  @override
  void didUpdateWidget(covariant RegisteredClassesSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      Future<void>.microtask(() {
        if (mounted) {
          widget.controller?.getListKelas();
        }
      });
    }
  }

  List<ClassItem> get _classes {
    final ctrl = widget.controller;
    if (ctrl == null) return _fallbackClasses;
    final enrolled = ctrl.listKelas.where((k) => !k.guru).toList();
    return [
      for (final kelas in enrolled) kelas.toClassItem(),
    ];
  }

  void _openClass(ClassItem data) {
    final trail = [widget.breadcrumbRoot, data.title];
    openPage(
      context,
      breadcrumb: trail,
      page: ClassDetailScreen(
        classData: data,
        breadcrumb: trail,
        controller: widget.controller,
      ),
    );
  }

  Future<void> _confirmLeave(ClassItem data) async {
    final yes = await showConfirmDialog(
      context,
      title: 'Batalkan Pendaftaran',
      message: 'Apakah anda yakin ingin membatalkan pendaftaran',
    );
    if (!yes || !mounted) return;

    final ctrl = widget.controller;
    if (ctrl != null) {
      final err = await ctrl.leaveKelas(data.code);
      if (!mounted) return;
      if (err != null) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(err)));
      } else {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(content: Text('Berhasil keluar dari kelas')),
          );
      }
    } else {
      setState(() => _fallbackClasses.remove(data));
    }
  }

  Future<void> _handleJoinClass(String code) async {
    final ctrl = widget.controller;
    if (ctrl != null) {
      final err = await ctrl.joinKelas(code);
      if (!mounted) return;
      if (err != null) {
        await showInfoDialog(
          context,
          title: 'Terjadi error',
          message: err,
        );
        return;
      }
      setState(() => _isJoining = false);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('Berhasil bergabung ke dalam kelas')),
        );
    } else {
      setState(() {
        _fallbackClasses.add(
          ClassItem(
            title: 'Kelas $code',
            grade: 'Kelas X',
            teacher: 'Pengajar',
            code: code,
          ),
        );
        _isJoining = false;
      });
    }
  }

  Widget _buildBody(BuildContext context) {
    final ctrl = widget.controller;

    if (_isJoining) {
      return Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: JoinClassForm(
            onCancel: () => setState(() => _isJoining = false),
            onJoined: _handleJoinClass,
          ),
        ),
      );
    }

    if (ctrl != null && ctrl.isLoading && ctrl.listKelas.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    final classes = _classes;

    if (ctrl != null && ctrl.errorMessage != null && classes.isEmpty) {
      return Column(
        children: [
          if (widget.listTopBar != null) widget.listTopBar!,
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      ctrl.errorMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.secondaryText),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: ctrl.getListKelas,
                      style: AppTheme.softCompactButton,
                      child: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    }

    if (classes.isEmpty) {
      return Column(
        children: [
          if (widget.listTopBar != null) widget.listTopBar!,
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: EmptyClassView(
                  message: widget.emptyMessage,
                  hint: widget.emptyHint,
                  onJoinClass: () => setState(() => _isJoining = true),
                  onAddClass: widget.onAddClass,
                ),
              ),
            ),
          ),
        ],
      );
    }

    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final h = responsiveHorizontalInset(
          width,
          maxWidth: 960,
        );

        final scrollHeader =
            constraints.maxHeight < 400 && widget.listTopBar == null;
        final header =
            widget.listTopBar ??
            SizedBox(
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: scrollHeader ? 0 : h,
                  vertical: 12,
                ),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    Text(
                      'Kelas Terdaftar',
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () => setState(() => _isJoining = true),
                      icon: const Icon(Icons.add_box_outlined, size: 18),
                      label: const Text('Gabung Kelas'),
                      style: AppTheme.softCompactButton,
                    ),
                  ],
                ),
              ),
            );

        return Column(
          children: [
            if (!scrollHeader) header,
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async => widget.controller?.getListKelas(),
                child: ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: responsiveListPadding(
                    width,
                    maxWidth: 960,
                    top: 0,
                    bottom: 20,
                  ),
                  itemCount: classes.length + (scrollHeader ? 1 : 0),
                  separatorBuilder: (_, i) =>
                      SizedBox(height: scrollHeader && i == 0 ? 0 : 12),
                  itemBuilder: (context, i) {
                    if (scrollHeader && i == 0) return header;
                    final index = scrollHeader ? i - 1 : i;
                    return ClassCard(
                      data: classes[index],
                      baseUrl: widget.controller?.baseUrl,
                      onTap: () => _openClass(classes[index]),
                      menuLabel: 'Batalkan Pendaftaran',
                      onMenuSelected: () => _confirmLeave(classes[index]),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = widget.controller;
    if (ctrl == null) {
      return _buildBody(context);
    }
    return ListenableBuilder(
      listenable: ctrl,
      builder: (context, _) => _buildBody(context),
    );
  }
}
