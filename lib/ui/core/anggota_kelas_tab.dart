import 'package:flutter/material.dart';
import 'package:path_mobile/data/kelas/kelas_model.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/ui/core/page_frame.dart';
import 'package:path_mobile/ui/core/responsive.dart';
import 'package:path_mobile/ui/core/user_avatar.dart';
import 'package:path_mobile/ui/kelas/kelas_controller.dart';

typedef AnggotaLoader =
    Future<(List<AnggotaKelasModel>?, String?)> Function();
typedef PromoteMemberCallback = Future<String?> Function(AnggotaKelasModel member);

class AnggotaKelasTab extends StatefulWidget {
  final String kodeKelas;
  final AnggotaLoader? loadMembers;
  final PromoteMemberCallback? onPromoteToGuru;
  final PromoteMemberCallback? onDemoteToMurid;
  final PromoteMemberCallback? onKickMurid;
  final int? currentUserId;
  final bool isAdmin;
  final double horizontalPadding;
  final String? baseUrl;

  const AnggotaKelasTab({
    super.key,
    required this.kodeKelas,
    this.loadMembers,
    this.onPromoteToGuru,
    this.onDemoteToMurid,
    this.onKickMurid,
    this.currentUserId,
    this.isAdmin = false,
    required this.horizontalPadding,
    this.baseUrl,
  });

  @override
  State<AnggotaKelasTab> createState() => _AnggotaKelasTabState();
}

class _AnggotaKelasTabState extends State<AnggotaKelasTab> {
  bool _isLoading = false;
  int? _mutatingUserId;
  String? _error;
  List<AnggotaKelasModel> _members = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant AnggotaKelasTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.kodeKelas != widget.kodeKelas) {
      _load();
    }
  }

  Future<void> _load() async {
    final loader = widget.loadMembers;
    if (loader == null) return;

    setState(() {
      _isLoading = true;
      _error = null;
    });

    final (members, err) = await loader();
    if (!mounted) return;

    setState(() {
      _isLoading = false;
      _error = err;
      if (members != null) {
        _members = members;
      }
    });
  }

  Future<void> _handlePromote(AnggotaKelasModel member) async {
    final onPromote = widget.onPromoteToGuru;
    if (onPromote == null || _mutatingUserId != null) return;

    final displayName = member.nama.isNotEmpty
        ? member.nama
        : 'Pengguna #${member.penggunaId}';
    final confirmed = await showConfirmDialog(
      context,
      title: 'Angkat Menjadi Guru',
      message: 'Apakah Anda yakin ingin mengangkat $displayName menjadi guru?',
    );
    if (!confirmed || !mounted) return;

    setState(() => _mutatingUserId = member.penggunaId);
    final err = await onPromote(member);
    if (!mounted) return;
    setState(() => _mutatingUserId = null);

    if (err != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(err)));
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('$displayName berhasil diangkat menjadi guru')),
      );
    await _load();
  }

  Future<void> _handleDemote(AnggotaKelasModel member) async {
    final onDemote = widget.onDemoteToMurid;
    if (onDemote == null || _mutatingUserId != null) return;

    final displayName = member.nama.isNotEmpty
        ? member.nama
        : 'Pengguna #${member.penggunaId}';
    final confirmed = await showConfirmDialog(
      context,
      title: 'Turunkan Menjadi Murid',
      message:
          'Apakah Anda yakin ingin menurunkan $displayName menjadi murid?',
    );
    if (!confirmed || !mounted) return;

    setState(() => _mutatingUserId = member.penggunaId);
    final err = await onDemote(member);
    if (!mounted) return;
    setState(() => _mutatingUserId = null);

    if (err != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(err)));
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$displayName berhasil diturunkan menjadi murid'),
        ),
      );
    await _load();
  }

  Future<void> _handleKick(AnggotaKelasModel member) async {
    final onKick = widget.onKickMurid;
    if (onKick == null ||
        member.isGuru ||
        member.penggunaId == widget.currentUserId ||
        _mutatingUserId != null) {
      return;
    }

    final displayName = member.nama.isNotEmpty
        ? member.nama
        : 'Pengguna #${member.penggunaId}';
    final confirmed = await showConfirmDialog(
      context,
      title: 'Keluarkan Murid',
      message:
          'Apakah Anda yakin ingin mengeluarkan $displayName dari kelas ini?',
    );
    if (!confirmed || !mounted) return;

    setState(() => _mutatingUserId = member.penggunaId);
    final err = await onKick(member);
    if (!mounted) return;
    setState(() => _mutatingUserId = null);

    if (err != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(err)));
      return;
    }

    setState(() {
      _members = _members
          .where((m) => m.penggunaId != member.penggunaId)
          .toList();
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$displayName berhasil dikeluarkan dari kelas'),
        ),
      );
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading && _members.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null && _members.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.secondaryText),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                style: AppTheme.softCompactButton,
                onPressed: _load,
                child: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    final teachers = _members.where((m) => m.isGuru).toList();
    final students = _members.where((m) => !m.isGuru).toList();
    final canDemoteTeachers =
        widget.onDemoteToMurid != null &&
        (widget.isAdmin ||
            (widget.currentUserId != null &&
                teachers.any(
                  (t) => t.utama && t.penggunaId == widget.currentUserId,
                )));

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: EdgeInsets.fromLTRB(
          widget.horizontalPadding,
          12,
          widget.horizontalPadding,
          24,
        ),
        children: [
          _AnggotaSectionCard(
            title: 'Guru',
            emptyMessage: 'Belum ada guru',
            members: teachers,
            isTeacherSection: true,
            baseUrl: widget.baseUrl,
            currentUserId: widget.currentUserId,
            mutatingUserId: _mutatingUserId,
            onDemote: canDemoteTeachers ? _handleDemote : null,
          ),
          const SizedBox(height: 12),
          _AnggotaSectionCard(
            title: 'Murid',
            emptyMessage: 'Belum ada murid',
            members: students,
            isTeacherSection: false,
            baseUrl: widget.baseUrl,
            currentUserId: widget.currentUserId,
            mutatingUserId: _mutatingUserId,
            onPromote: widget.onPromoteToGuru == null ? null : _handlePromote,
            onKick: widget.onKickMurid == null ? null : _handleKick,
          ),
        ],
      ),
    );
  }
}

class _AnggotaSectionCard extends StatelessWidget {
  final String title;
  final String emptyMessage;
  final List<AnggotaKelasModel> members;
  final bool isTeacherSection;
  final String? baseUrl;
  final int? currentUserId;
  final int? mutatingUserId;
  final ValueChanged<AnggotaKelasModel>? onPromote;
  final ValueChanged<AnggotaKelasModel>? onDemote;
  final ValueChanged<AnggotaKelasModel>? onKick;

  const _AnggotaSectionCard({
    required this.title,
    required this.emptyMessage,
    required this.members,
    required this.isTeacherSection,
    this.baseUrl,
    this.currentUserId,
    this.mutatingUserId,
    this.onPromote,
    this.onDemote,
    this.onKick,
  });

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts[1][0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: AppTheme.cardElevation,
      shadowColor: AppTheme.shadowColor,
      margin: EdgeInsets.zero,
      color: AppColors.card,
      surfaceTintColor: Colors.transparent,
      shape: AppTheme.cardShape(),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
<<<<<<< HEAD
                      fontSize: 17.5,
=======
                      fontSize: 16,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                      fontWeight: FontWeight.w700,
                      color: isTeacherSection
                          ? AppColors.color1
                          : AppColors.text,
                    ),
                  ),
                ),
                Text(
                  '${members.length} Orang',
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
            const Divider(height: 18, thickness: 1, color: Colors.black12),
            if (members.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Text(
                  emptyMessage,
                  style: const TextStyle(
<<<<<<< HEAD
                    fontSize: 15.5,
=======
                    fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                    color: AppColors.secondaryText,
                  ),
                ),
              )
            else
              for (var i = 0; i < members.length; i++) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      UserAvatar(
                        picturePath: members[i].profilePicture,
                        baseUrl: baseUrl,
                        radius: 20,
                        backgroundColor: isTeacherSection
                            ? AppColors.color1
                            : AppColors.color2.withValues(alpha: 0.3),
                        fallback: Text(
                          _initials(members[i].nama),
                          style: TextStyle(
<<<<<<< HEAD
                            fontSize: 14.5,
=======
                            fontSize: 13.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                            fontWeight: FontWeight.w600,
                            color: isTeacherSection
                                ? Colors.white
                                : AppColors.color3,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              members[i].nama.isNotEmpty
                                  ? members[i].nama
                                  : 'Pengguna #${members[i].penggunaId}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
<<<<<<< HEAD
                                fontSize: 16,
=======
                                fontSize: 15,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                                fontWeight: FontWeight.w600,
                                color: AppColors.text,
                              ),
                            ),
                            if (members[i].email.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text(
                                members[i].email,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
<<<<<<< HEAD
                                  fontSize: 14.5,
=======
                                  fontSize: 13,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                                  color: AppColors.secondaryText,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isTeacherSection
                              ? (members[i].utama
                                    ? AppColors.color1
                                    : AppColors.color1.withValues(alpha: 0.12))
                              : AppColors.background,
                          borderRadius: BorderRadius.circular(
                            AppTheme.cardRadius,
                          ),
                        ),
                        child: Text(
                          isTeacherSection
                              ? (members[i].utama ? 'Guru Utama' : 'Guru')
                              : 'Murid',
                          style: TextStyle(
<<<<<<< HEAD
                            fontSize: 13.5,
=======
                            fontSize: 12,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                            fontWeight: FontWeight.w600,
                            color: isTeacherSection
                                ? (members[i].utama
                                      ? Colors.white
                                      : AppColors.color3)
                                : AppColors.secondaryText,
                          ),
                        ),
                      ),
                      if (isTeacherSection &&
                          onDemote != null &&
                          !members[i].utama &&
                          members[i].penggunaId != currentUserId) ...[
                        const SizedBox(width: 4),
                        if (mutatingUserId == members[i].penggunaId)
                          const SizedBox(
                            width: 28,
                            height: 28,
                            child: Padding(
                              padding: EdgeInsets.all(4),
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          )
                        else
                          SizedBox(
                            width: 32,
                            height: 32,
                            child: PopupMenuButton<int>(
                              key: ValueKey(
                                'demote_menu_${members[i].penggunaId}',
                              ),
                              padding: EdgeInsets.zero,
                              iconSize: 20,
                              icon: const Icon(
                                Icons.more_vert,
                                color: AppColors.text,
                              ),
                              tooltip: 'Opsi anggota',
                              elevation: AppTheme.cardElevation,
                              shadowColor: AppTheme.shadowColor,
                              color: AppColors.background,
                              surfaceTintColor: Colors.transparent,
                              shape: AppTheme.cardShape(),
                              enabled: mutatingUserId == null,
                              onSelected: (_) => onDemote!(members[i]),
                              itemBuilder: (_) => const [
                                PopupMenuItem<int>(
                                  value: 0,
                                  child: Text('Turunkan menjadi murid'),
                                ),
                              ],
                            ),
                          ),
                      ],
                      if (!isTeacherSection &&
                          (onPromote != null ||
                              (onKick != null &&
                                  members[i].penggunaId != currentUserId))) ...[
                        const SizedBox(width: 4),
                        if (mutatingUserId == members[i].penggunaId)
                          const SizedBox(
                            width: 28,
                            height: 28,
                            child: Padding(
                              padding: EdgeInsets.all(4),
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          )
                        else
                          SizedBox(
                            width: 32,
                            height: 32,
                            child: PopupMenuButton<String>(
                              key: ValueKey(
                                'murid_menu_${members[i].penggunaId}',
                              ),
                              padding: EdgeInsets.zero,
                              iconSize: 20,
                              icon: const Icon(
                                Icons.more_vert,
                                color: AppColors.text,
                              ),
                              tooltip: 'Opsi anggota',
                              elevation: AppTheme.cardElevation,
                              shadowColor: AppTheme.shadowColor,
                              color: AppColors.background,
                              surfaceTintColor: Colors.transparent,
                              shape: AppTheme.cardShape(),
                              enabled: mutatingUserId == null,
                              onSelected: (action) {
                                if (action == 'promote') {
                                  onPromote?.call(members[i]);
                                } else if (action == 'kick') {
                                  onKick?.call(members[i]);
                                }
                              },
                              itemBuilder: (_) => [
                                if (onPromote != null)
                                  const PopupMenuItem<String>(
                                    value: 'promote',
                                    child: Text('Angkat menjadi guru'),
                                  ),
                                if (onKick != null &&
                                    members[i].penggunaId != currentUserId)
                                  const PopupMenuItem<String>(
                                    value: 'kick',
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.person_remove_outlined,
                                          size: 18,
                                          color: AppColors.error,
                                        ),
                                        SizedBox(width: 8),
                                        Flexible(
                                          child: Text(
                                            'Keluarkan dari kelas',
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color: AppColors.error,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                      ],
                    ],
                  ),
                ),
                if (i < members.length - 1)
                  const Divider(
                    height: 1,
                    thickness: 1,
                    color: Colors.black12,
                  ),
              ],
          ],
        ),
      ),
    );
  }
}

class AnggotaKelasScreen extends StatefulWidget {
  final String kodeKelas;
  final KelasController controller;

  const AnggotaKelasScreen({
    super.key,
    required this.kodeKelas,
    required this.controller,
  });

  @override
  State<AnggotaKelasScreen> createState() => _AnggotaKelasScreenState();
}

class _AnggotaKelasScreenState extends State<AnggotaKelasScreen> {
  String? _className;
  bool _isGuru = false;

  @override
  void initState() {
    super.initState();
    _loadClassInfo();
  }

  Future<void> _loadClassInfo() async {
    final kelas = await widget.controller.getKelas(widget.kodeKelas);
    if (!mounted || kelas == null) return;
    setState(() {
      _className = kelas.nama;
      _isGuru = kelas.guru;
    });
  }

  @override
  Widget build(BuildContext context) {
    final title = _className ?? 'Anggota Kelas';
    return PageFrame(
      breadcrumb: ['Kelas', _className ?? widget.kodeKelas, 'Anggota'],
      child: LayoutBuilder(
        builder: (context, constraints) {
          final h = responsiveHorizontalInset(
            constraints.maxWidth,
            maxWidth: 960,
          );
          return Column(
            children: [
              Padding(
                padding: alignedBackTitlePadding(h),
                child: BackTitleRow(title: title),
              ),
              Expanded(
                child: AnggotaKelasTab(
                  kodeKelas: widget.kodeKelas,
                  baseUrl: widget.controller.baseUrl,
                  currentUserId: widget.controller.currentUserId,
                  isAdmin: widget.controller.isAdmin,
                  loadMembers: () =>
                      widget.controller.getListAnggota(widget.kodeKelas),
                  onPromoteToGuru: _isGuru
                      ? (member) => widget.controller.promoteToGuru(
                          widget.kodeKelas,
                          member.penggunaId,
                        )
                      : null,
                  onDemoteToMurid: _isGuru || widget.controller.isAdmin
                      ? (member) => widget.controller.demoteToMurid(
                          widget.kodeKelas,
                          member.penggunaId,
                        )
                      : null,
                  onKickMurid: _isGuru || widget.controller.isAdmin
                      ? (member) => widget.controller.kickMurid(
                          widget.kodeKelas,
                          member.penggunaId,
                        )
                      : null,
                  horizontalPadding: h,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
