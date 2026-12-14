import 'package:flutter/material.dart';
import 'package:path_mobile/data/admin/admin_model.dart';
import 'package:path_mobile/data/kelas/kelas_model.dart';
import 'package:path_mobile/data/kelas/kelas_repository.dart';
import 'package:path_mobile/ui/core/anggota_kelas_tab.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/ui/core/class_header.dart';
import 'package:path_mobile/ui/core/page_frame.dart';
import 'package:path_mobile/ui/core/post_card.dart';
import 'package:path_mobile/ui/core/responsive.dart';

class AdminKelasDetailScreen extends StatefulWidget {
  final AdminKelasModel kelas;
  final KelasRepository? kelasRepository;
  final Future<AdminKelasModel?> Function(AdminKelasModel kelas)?
  onChangePengampu;
  final Future<AdminKelasModel?> Function(AdminKelasModel kelas)?
  onChangeBanner;

  const AdminKelasDetailScreen({
    super.key,
    required this.kelas,
    this.kelasRepository,
    this.onChangePengampu,
    this.onChangeBanner,
  });

  @override
  State<AdminKelasDetailScreen> createState() => _AdminKelasDetailScreenState();
}

class _AdminKelasDetailScreenState extends State<AdminKelasDetailScreen> {
  late AdminKelasModel _kelas = widget.kelas;
  int _tabIndex = 0;
  bool _loadingPosts = false;
  String? _postsError;
  List<PostinganModel> _materi = const [];
  List<PostinganModel> _tugas = const [];

  @override
  void initState() {
    super.initState();
    _loadPosts();
  }

  Future<void> _loadPosts() async {
    final repo = widget.kelasRepository;
    if (repo == null) return;
    setState(() {
      _loadingPosts = true;
      _postsError = null;
    });

    final results = await Future.wait([
      repo.getListPostingan(
        _kelas.kodeKelas,
        tipe: PostinganModel.tipeMateri,
      ),
      repo.getListPostingan(
        _kelas.kodeKelas,
        tipe: PostinganModel.tipeTugas,
      ),
    ]);
    if (!mounted) return;

    final (materiList, materiErr) = results[0];
    final (tugasList, tugasErr) = results[1];
    final firstError = materiErr ?? tugasErr;
    setState(() {
      _loadingPosts = false;
      _postsError = firstError;
      if (materiList != null) _materi = materiList;
      if (tugasList != null) _tugas = tugasList;
    });
    if (firstError != null && (_materi.isNotEmpty || _tugas.isNotEmpty)) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(firstError)));
    }
  }

  Future<void> _editPengampu() async {
    final handler = widget.onChangePengampu;
    if (handler == null) return;
    final updated = await handler(_kelas);
    if (updated != null && mounted) {
      setState(() => _kelas = updated);
    }
  }

  Future<void> _editBanner() async {
    final handler = widget.onChangeBanner;
    if (handler == null) return;
    final updated = await handler(_kelas);
    if (updated != null && mounted) {
      setState(() => _kelas = updated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final k = _kelas;

    return LayoutBuilder(
      builder: (context, constraints) {
        final h = responsiveHorizontalInset(
          constraints.maxWidth,
          maxWidth: 960,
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
                      classData: k.toClassItem(),
                      baseUrl: widget.kelasRepository?.baseUrl,
                      showCodePill: true,
                      onChangePengampu: widget.onChangePengampu != null
                          ? _editPengampu
                          : null,
                      onChangeBanner: widget.onChangeBanner != null
                          ? _editBanner
                          : null,
                    ),
                  ),
                ],
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: PinnedHeaderBarDelegate(
                height: 52,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: h, vertical: 6),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          ChoiceChip(
                            label: const Text('Postingan'),
                            selected: _tabIndex == 0,
                            onSelected: (_) => setState(() => _tabIndex = 0),
                          ),
                          const SizedBox(width: 8),
                          ChoiceChip(
                            label: const Text('Anggota'),
                            selected: _tabIndex == 1,
                            onSelected: (_) => setState(() => _tabIndex = 1),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
          body: _tabIndex == 1
              ? AnggotaKelasTab(
                  key: ValueKey('anggota_${k.kodeKelas}_${k.pengampu}'),
                  kodeKelas: k.kodeKelas,
                  horizontalPadding: h,
                  baseUrl: widget.kelasRepository?.baseUrl,
                  currentUserId: widget.kelasRepository?.currentUserId,
                  isAdmin: true,
                  loadMembers: widget.kelasRepository != null
                      ? () =>
                            widget.kelasRepository!.getListAnggota(k.kodeKelas)
                      : null,
                  onDemoteToMurid: widget.kelasRepository != null
                      ? (member) => widget.kelasRepository!.demoteToMurid(
                          k.kodeKelas,
                          member.penggunaId,
                        )
                      : null,
                  onKickMurid: widget.kelasRepository != null
                      ? (member) => widget.kelasRepository!.kickMurid(
                          k.kodeKelas,
                          member.penggunaId,
                        )
                      : null,
                )
              : _buildPostsTab(h),
        );
      },
    );
  }

  Widget _buildPostsTab(double horizontalPadding) {
    if (_loadingPosts && _materi.isEmpty && _tugas.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_postsError != null && _materi.isEmpty && _tugas.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _postsError!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.secondaryText),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _loadPosts,
                style: AppTheme.softCompactButton,
                child: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    final combined = <AdminPostEntry>[
      for (final m in _materi) AdminPostEntry(post: m, isTugas: false),
      for (final t in _tugas) AdminPostEntry(post: t, isTugas: true),
    ]..sort((a, b) => b.post.dibuat.compareTo(a.post.dibuat));

    if (combined.isEmpty) {
      return RefreshIndicator(
        onRefresh: _loadPosts,
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: const Center(
                child: Text(
                  'Belum ada postingan di kelas ini',
                  style: TextStyle(color: AppColors.secondaryText),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadPosts,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          horizontalPadding,
          4,
          horizontalPadding,
          24,
        ),
        itemCount: combined.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final entry = combined[i];
          return PostCard(
            icon: entry.isTugas
                ? Icons.assignment_outlined
                : Icons.menu_book_outlined,
            label: entry.isTugas ? 'Tugas' : 'Materi',
            title: entry.post.judul,
            date: entry.post.dibuat,
            onTap: () => openPage(
              context,
              breadcrumb: ['Admin', 'Kelas', _kelas.nama, entry.post.judul],
              page: AdminPostDetailScreen(
                post: entry.post,
                isTugas: entry.isTugas,
                baseUrl: widget.kelasRepository?.baseUrl,
              ),
            ),
          );
        },
      ),
    );
  }
}

class AdminPostEntry {
  final PostinganModel post;
  final bool isTugas;

  const AdminPostEntry({required this.post, required this.isTugas});
}

class AdminPostDetailScreen extends StatelessWidget {
  final PostinganModel post;
  final bool isTugas;
  final String? baseUrl;

  const AdminPostDetailScreen({
    super.key,
    required this.post,
    required this.isTugas,
    this.baseUrl,
  });

  @override
  Widget build(BuildContext context) {
    final items = post.lampiranItems;

    return LayoutBuilder(
      builder: (context, constraints) {
        final h = responsiveHorizontalInset(
          constraints.maxWidth,
          maxWidth: 960,
        );
        return ListView(
          padding: EdgeInsets.fromLTRB(h, 4, h, 24),
          children: [
            BackTitleRow(title: isTugas ? 'Detail Tugas' : 'Detail Materi'),
            const SizedBox(height: 6),
            MaterialDetailHeader(
              categoryLabel: isTugas ? 'Tugas' : 'Materi',
              categoryIcon: isTugas
                  ? Icons.assignment_outlined
                  : Icons.menu_book_outlined,
              accentColor: isTugas ? AppColors.color3 : AppColors.color1,
              title: post.judul,
              metaItems: [
                DetailHeaderMeta(
                  icon: Icons.calendar_today_outlined,
                  label: formatTanggal(post.dibuat),
                ),
                if (items.isNotEmpty)
                  DetailHeaderMeta(
                    icon: Icons.attach_file_rounded,
                    label: '${items.length} lampiran',
                  ),
              ],
            ),
            if (post.deskripsi.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                post.deskripsi,
                style: const TextStyle(
<<<<<<< HEAD
                  fontSize: 16,
=======
                  fontSize: 15,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                  height: 1.55,
                  color: AppColors.text,
                ),
              ),
            ],
            if (items.isNotEmpty) ...[
              const SizedBox(height: 20),
              const Text(
                'Lampiran',
                style: TextStyle(
<<<<<<< HEAD
                  fontSize: 17.5,
=======
                  fontSize: 16,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 10),
              for (final item in items) ...[
                FileCard.fromItem(item, baseUrl: baseUrl),
                const SizedBox(height: 10),
              ],
            ],
          ],
        );
      },
    );
  }
}
