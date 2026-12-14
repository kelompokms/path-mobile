import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:path_mobile/data/pengajar/pengajar_model.dart';
import 'package:path_mobile/ui/core/anggota_kelas_tab.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/ui/core/class_card.dart';
import 'package:path_mobile/ui/core/class_header.dart';
import 'package:path_mobile/ui/core/page_frame.dart';
import 'package:path_mobile/ui/core/post_card.dart';
import 'package:path_mobile/ui/core/responsive.dart';
import 'package:path_mobile/ui/pengajar/buat_materi_screen.dart';
import 'package:path_mobile/ui/pengajar/pengajar_controller.dart';
import 'package:path_mobile/ui/pengajar/pengajar_items.dart';
import 'package:path_mobile/ui/pengajar/pengajar_materi_detail_screen.dart';
import 'package:path_mobile/ui/pengajar/pengajar_tugas_detail_screen.dart';
import 'package:path_mobile/ui/pengajar/pengajar_widgets.dart';
import 'package:path_mobile/ui/pengajar/tugas_form_screen.dart';
import 'package:path_mobile/utils/lampiran_helper.dart';

class PengajarDetailScreen extends StatefulWidget {
  final ClassItem classData;
  final PengajarController? controller;
  final String breadcrumbRoot;
  final int initialTab;

  const PengajarDetailScreen({
    super.key,
    required this.classData,
    this.controller,
    this.breadcrumbRoot = 'Pengajar',
    this.initialTab = 0,
  });

  @override
  State<PengajarDetailScreen> createState() => _PengajarDetailScreenState();
}

class _PengajarDetailScreenState extends State<PengajarDetailScreen> {
  late ClassItem _class;
  bool get _isGuru => _class.isGuru;

  bool _isLoading = false;
  String? _errorMessage;
  List<MateriPengajar> _materiList = [];
  List<TugasPengajar> _tugasList = [];

  @override
  void initState() {
    super.initState();
    _class = widget.classData;
    _loadPosts();
  }

  @override
  void didUpdateWidget(covariant PengajarDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.classData != widget.classData) {
      _class = widget.classData;
    }
  }

  Future<void> _editKelas() async {
    if (!_isGuru) return;
    final updated = await editKelasWithDialog(
      context,
      _class,
      widget.controller,
    );
    if (updated != null && mounted) {
      setState(() => _class = updated);
    }
  }

  Future<void> _changeBanner() async {
    if (!_isGuru && !(widget.controller?.isAdmin ?? false)) return;
    final updated = await changeKelasBannerWithDialog(
      context,
      _class,
      widget.controller,
    );
    if (updated != null && mounted) {
      setState(() => _class = updated);
    }
  }

  Future<void> _loadPosts() async {
    final ctrl = widget.controller;
    if (ctrl == null) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final results = await Future.wait([
      ctrl.getListMateri(_class.code),
      ctrl.getListTugas(_class.code),
    ]);

    if (!mounted) return;

    final (materiModels, materiErr) = results[0];
    final (tugasModels, tugasErr) = results[1];
    final firstError = materiErr ?? tugasErr;

    setState(() {
      _isLoading = false;
      _errorMessage = firstError;
      if (materiModels != null) {
        _materiList = materiModels.map(MateriPengajar.fromModel).toList();
      }
      if (tugasModels != null) {
        _tugasList = tugasModels.map(TugasPengajar.fromModel).toList();
      }
    });

    if (firstError != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(firstError)));
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<bool> _handleMateriCreated(MateriPengajar materi) async {
    if (!_isGuru) return false;
    final ctrl = widget.controller;
    if (ctrl != null) {
      final (created, err) = await ctrl.createMateri(
        _class.code,
        judul: materi.title,
        deskripsi: materi.description,
        lampiran: materi.lampiran,
      );
      if (!mounted) return false;
      if (err != null) {
        _showSnackBar(err);
        return false;
      }
      if (created != null) {
        final createdMateri = MateriPengajar.fromModel(created)
          ..lampiran = mergeLampiranWithLocal(
            created.lampiranItems,
            materi.lampiran,
          );
        setState(() {
          _materiList.insert(0, createdMateri);
        });
        return true;
      }
    }
    setState(() {
      _materiList.insert(0, materi);
    });
    return true;
  }

  Future<bool> _handleTugasCreated(TugasPengajar tugas) async {
    if (!_isGuru) return false;
    final ctrl = widget.controller;
    if (ctrl != null) {
      final (created, err) = await ctrl.createTugas(
        _class.code,
        judul: tugas.title,
        deskripsi: tugas.description,
        lampiran: tugas.lampiran,
        tenggatWaktu: tugas.dueDate,
      );
      if (!mounted) return false;
      if (err != null) {
        _showSnackBar(err);
        return false;
      }
      if (created != null) {
        tugas
          ..id = created.id
          ..title = created.judul
          ..description = created.deskripsi
          ..postedAt = created.dibuat
          ..dueDate = created.tenggatWaktu ?? tugas.dueDate
          ..lampiran = mergeLampiranWithLocal(
            created.lampiranItems,
            tugas.lampiran,
          );
      }
    }
    setState(() {
      _tugasList.insert(0, tugas);
    });
    return true;
  }

  Future<bool> _handleTugasEdited(
    TugasPengajar target,
    TugasPengajar draft,
  ) async {
    if (!_isGuru) return false;
    final ctrl = widget.controller;
    PostinganModel? savedModel;
    if (ctrl != null) {
      if (target.id == null) {
        _showSnackBar('ID postingan tidak ditemukan');
        return false;
      }
      final (updated, err) = await ctrl.editPostingan(
        _class.code,
        target.id!,
        judul: draft.title,
        deskripsi: draft.description,
        lampiran: draft.lampiran,
        tipe: PostinganModel.tipeTugas,
        menerimaKiriman: draft.acceptSubmissions != target.acceptSubmissions
            ? draft.acceptSubmissions
            : null,
        tenggatWaktu: draft.dueDate,
        hapusTenggat: target.dueDate != null && draft.dueDate == null,
      );
      if (!mounted) return false;
      if (err != null) {
        _showSnackBar(err);
        return false;
      }
      savedModel = updated;
    }
    setState(() {
      target
        ..title = savedModel?.judul ?? draft.title
        ..description = savedModel?.deskripsi ?? draft.description
        ..dueDate = savedModel != null ? savedModel.tenggatWaktu : draft.dueDate
        ..acceptSubmissions =
            savedModel?.menerimaKiriman ?? draft.acceptSubmissions
        ..lampiran = savedModel != null
            ? mergeLampiranWithLocal(savedModel.lampiranItems, draft.lampiran)
            : List<LampiranItem>.from(draft.lampiran);
    });
    _showSnackBar('Tugas berhasil diperbarui');
    return true;
  }

  Future<bool> _editMateri(MateriPengajar m) async {
    if (!_isGuru) return false;
    final result =
        await showDialog<
          ({String title, String description, List<LampiranItem> lampiran})
        >(
          context: context,
          builder: (_) => EditPostinganDialog(
            headerTitle: 'Edit Materi',
            initialTitle: m.title,
            initialDescription: m.description,
            initialLampiran: m.lampiran,
            onUploadFiles: widget.controller?.uploadPostinganFiles,
            baseUrl: widget.controller?.baseUrl,
            titleHint: 'Edit judul materi disini',
            descHint: 'Edit deskripsi materi disini',
          ),
        );
    if (result == null || !mounted) return false;

    final ctrl = widget.controller;
    PostinganModel? savedModel;
    if (ctrl != null) {
      if (m.id == null) {
        _showSnackBar('ID postingan tidak ditemukan');
        return false;
      }
      final (updated, err) = await ctrl.editPostingan(
        _class.code,
        m.id!,
        judul: result.title,
        deskripsi: result.description,
        lampiran: result.lampiran,
        tipe: PostinganModel.tipeMateri,
      );
      if (!mounted) return false;
      if (err != null) {
        _showSnackBar(err);
        return false;
      }
      savedModel = updated;
    }

    setState(() {
      m
        ..title = savedModel?.judul ?? result.title
        ..description = savedModel?.deskripsi ?? result.description
        ..lampiran = savedModel != null
            ? mergeLampiranWithLocal(savedModel.lampiranItems, result.lampiran)
            : List<LampiranItem>.from(result.lampiran);
    });
    _showSnackBar('Materi berhasil diperbarui');
    return true;
  }

  Future<bool> _deleteMateri(MateriPengajar m) async {
    if (!_isGuru) return false;
    final confirmed = await showConfirmDialog(
      context,
      title: 'Hapus Materi',
      message: 'Apakah Anda yakin ingin menghapus materi "${m.title}"?',
    );
    if (!confirmed || !mounted) return false;

    final ctrl = widget.controller;
    if (ctrl != null && m.id != null) {
      final err = await ctrl.deletePostingan(_class.code, m.id!);
      if (!mounted) return false;
      if (err != null) {
        _showSnackBar(err);
        return false;
      }
    }
    setState(() {
      _materiList.remove(m);
    });
    _showSnackBar('Materi berhasil dihapus');
    return true;
  }

  Future<bool> _deleteTugas(TugasPengajar t) async {
    if (!_isGuru) return false;
    final confirmed = await showConfirmDialog(
      context,
      title: 'Hapus Tugas',
      message:
          'Apakah Anda yakin ingin menghapus tugas "${t.title}" beserta seluruh pengumpulannya?',
    );
    if (!confirmed || !mounted) return false;

    final ctrl = widget.controller;
    if (ctrl != null && t.id != null) {
      final err = await ctrl.deletePostingan(_class.code, t.id!);
      if (!mounted) return false;
      if (err != null) {
        _showSnackBar(err);
        return false;
      }
    }
    setState(() {
      _tugasList.remove(t);
    });
    _showSnackBar('Tugas berhasil dihapus');
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      initialIndex: widget.initialTab.clamp(0, 2),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final h = responsiveHorizontalInset(
            constraints.maxWidth,
            maxWidth: 960,
          );
          final canManageClass =
              _isGuru || (widget.controller?.isAdmin ?? false);
          final tabBar = TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorSize: TabBarIndicatorSize.label,
            indicatorColor: AppColors.color1,
            labelColor: AppColors.color1,
            unselectedLabelColor: AppColors.secondaryText,
            labelStyle: const TextStyle(
<<<<<<< HEAD
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            unselectedLabelStyle: const TextStyle(fontSize: 16),
=======
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
            unselectedLabelStyle: const TextStyle(fontSize: 15),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
            dividerColor: Colors.black12,
            padding: EdgeInsets.only(left: math.max(8.0, h - 8)),
            tabs: const [
              Tab(text: 'Materi'),
              Tab(text: 'Tugas'),
              Tab(text: 'Anggota'),
            ],
          );
          return NestedScrollView(
            headerSliverBuilder: (context, _) => [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: alignedBackTitlePadding(h),
                      child: const BackTitleRow(title: 'Detail Kelas'),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(h, 2, h, 8),
                      child: ClassDetailHeader(
                        classData: _class,
                        baseUrl: widget.controller?.baseUrl,
<<<<<<< HEAD
                        showCodePill: true,
                        onCodePillTap: _isGuru
                            ? () => showClassCodeDialog(context, _class)
                            : null,
=======
                        showCodePill: false,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                        onEditClass: _isGuru ? _editKelas : null,
                        onChangeBanner: canManageClass ? _changeBanner : null,
                      ),
                    ),
                  ],
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: PinnedHeaderBarDelegate(
                  height: tabBar.preferredSize.height,
                  child: tabBar,
                ),
              ),
            ],
            body: TabBarView(
              children: [
                _isLoading && _materiList.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : _buildMateriTab(h),
                _isLoading && _tugasList.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : _buildTugasTab(h),
                AnggotaKelasTab(
                  kodeKelas: _class.code,
                  baseUrl: widget.controller?.baseUrl,
                  currentUserId: widget.controller?.currentUserId,
                  isAdmin: widget.controller?.isAdmin ?? false,
                  loadMembers: widget.controller == null
                      ? null
                      : () => widget.controller!.getListAnggota(_class.code),
                  onPromoteToGuru: _isGuru && widget.controller != null
                      ? (member) => widget.controller!.promoteToGuru(
                          _class.code,
                          member.penggunaId,
                        )
                      : null,
                  onDemoteToMurid: _isGuru && widget.controller != null
                      ? (member) => widget.controller!.demoteToMurid(
                          _class.code,
                          member.penggunaId,
                        )
                      : null,
                  onKickMurid: canManageClass && widget.controller != null
                      ? (member) => widget.controller!.kickMurid(
                          _class.code,
                          member.penggunaId,
                        )
                      : null,
                  horizontalPadding: h,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMateriTab(double horizontalPadding) {
    final header = _isGuru
        ? Padding(
            padding: const EdgeInsets.only(bottom: 12),
<<<<<<< HEAD
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                onPressed: () => openPage(
                  context,
                  breadcrumb: [
                    widget.breadcrumbRoot,
                    _class.title,
                    'Buat Materi',
                  ],
                  page: BuatMateriScreen(
                    classData: _class,
                    controller: widget.controller,
                    breadcrumbRoot: widget.breadcrumbRoot,
                    onCreated: _handleMateriCreated,
                  ),
                ),
                icon: const Icon(Icons.add_box_outlined, size: 20),
=======
            child: ClassCodeCard(
              classData: _class,
              trailingAction: FilledButton.icon(
                onPressed: () => openPage(
                  context,
                  breadcrumb: [
                    widget.breadcrumbRoot,
                    _class.title,
                    'Buat Materi',
                  ],
                  page: BuatMateriScreen(
                    classData: _class,
                    controller: widget.controller,
                    breadcrumbRoot: widget.breadcrumbRoot,
                    onCreated: _handleMateriCreated,
                  ),
                ),
                icon: const Icon(Icons.add_box_outlined, size: 18),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                label: const Text('Buat Materi'),
              ),
            ),
          )
        : null;

    return RefreshIndicator(
      onRefresh: _loadPosts,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          horizontalPadding,
          12,
          horizontalPadding,
          20,
        ),
        children: [
          ?header,
          if (_materiList.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Belum ada materi',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.secondaryText),
                  ),
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _loadPosts,
                      style: AppTheme.softCompactButton,
                      child: const Text('Coba Lagi'),
                    ),
                  ],
                ],
              ),
            )
          else
            for (var i = 0; i < _materiList.length; i++) ...[
              if (i > 0) const SizedBox(height: 10),
              PostCard(
                icon: Icons.menu_book_outlined,
                label: 'Materi Baru:',
                title: _materiList[i].title,
                date: _materiList[i].postedAt,
                onTap: () => openPage(
                  context,
                  breadcrumb: [
                    widget.breadcrumbRoot,
                    _class.title,
                    _materiList[i].title,
                  ],
                  page: PengajarMateriDetailScreen(
                    materi: _materiList[i],
                    isGuru: _isGuru,
                    controller: widget.controller,
                    jenjang: _class.grade,
                    baseUrl: widget.controller?.baseUrl,
                    onEdit: _isGuru ? () => _editMateri(_materiList[i]) : null,
                    onDelete:
                        _isGuru ? () => _deleteMateri(_materiList[i]) : null,
                  ),
                ),
                menuLabels: _isGuru ? const ['Edit', 'Hapus'] : null,
                onMenuItemSelected: _isGuru
                    ? (idx) {
                        if (idx == 0) {
                          _editMateri(_materiList[i]);
                        } else {
                          _deleteMateri(_materiList[i]);
                        }
                      }
                    : null,
              ),
            ],
        ],
      ),
    );
  }

  Widget _buildTugasTab(double horizontalPadding) {
    final header = _isGuru
        ? Padding(
            padding: const EdgeInsets.only(bottom: 12),
<<<<<<< HEAD
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
=======
            child: Align(
              alignment: Alignment.centerLeft,
              child: ElevatedButton.icon(
                style: AppTheme.softCompactButton,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                onPressed: () => openPage(
                  context,
                  breadcrumb: [
                    widget.breadcrumbRoot,
                    _class.title,
                    'Tugas',
                    'Buat Tugas',
                  ],
                  page: TugasFormScreen(
                    classData: _class,
                    controller: widget.controller,
                    onSaved: _handleTugasCreated,
                    onEditedCreated: _handleTugasEdited,
                  ),
                ),
                icon: const Icon(Icons.add_box_outlined, size: 20),
                label: const Text('Tambah Tugas'),
              ),
            ),
          )
        : null;

    return RefreshIndicator(
      onRefresh: _loadPosts,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          horizontalPadding,
          12,
          horizontalPadding,
          20,
        ),
        children: [
          ?header,
          if (_tugasList.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Belum ada tugas',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.secondaryText),
                  ),
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _loadPosts,
                      style: AppTheme.softCompactButton,
                      child: const Text('Coba Lagi'),
                    ),
                  ],
                ],
              ),
            )
          else
            for (var i = 0; i < _tugasList.length; i++) ...[
              if (i > 0) const SizedBox(height: 10),
              PostCard(
                icon: Icons.list_alt_outlined,
                label: 'Tugas Baru:',
                title: _tugasList[i].title,
                date: _tugasList[i].postedAt,
                onTap: () => openPage(
                  context,
                  breadcrumb: [
                    widget.breadcrumbRoot,
                    _class.title,
                    _tugasList[i].title,
                  ],
                  page: PengajarTugasDetailScreen(
                    classData: _class,
                    tugas: _tugasList[i],
                    isGuru: _isGuru,
                    controller: widget.controller,
                    baseUrl: widget.controller?.baseUrl,
                    onEdited: _isGuru
                        ? (draft) => _handleTugasEdited(_tugasList[i], draft)
                        : null,
                    onDelete:
                        _isGuru ? () => _deleteTugas(_tugasList[i]) : null,
                  ),
                ),
                menuLabels: _isGuru ? const ['Edit', 'Hapus'] : null,
                onMenuItemSelected: _isGuru
                    ? (idx) {
                        if (idx == 0) {
                          openPage(
                            context,
                            breadcrumb: [
                              widget.breadcrumbRoot,
                              _class.title,
                              'Tugas',
                              'Edit Tugas',
                            ],
                            page: TugasFormScreen(
                              classData: _class,
                              existing: _tugasList[i],
                              controller: widget.controller,
                              onSaved: (draft) =>
                                  _handleTugasEdited(_tugasList[i], draft),
                            ),
                          );
                        } else {
                          _deleteTugas(_tugasList[i]);
                        }
                      }
                    : null,
              ),
            ],
        ],
      ),
    );
  }
}
