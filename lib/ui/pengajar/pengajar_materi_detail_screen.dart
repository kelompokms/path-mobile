import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/ui/core/class_header.dart';
import 'package:path_mobile/ui/core/page_frame.dart';
import 'package:path_mobile/ui/core/post_card.dart';
import 'package:path_mobile/ui/core/responsive.dart';
import 'package:path_mobile/ui/pengajar/pengajar_controller.dart';
import 'package:path_mobile/ui/pengajar/pengajar_items.dart';
import 'package:path_mobile/utils/lampiran_helper.dart';
import 'package:url_launcher/url_launcher.dart';

class PengajarMateriDetailScreen extends StatefulWidget {
  final MateriPengajar materi;
  final bool isGuru;
  final PengajarController? controller;
  final String jenjang;
  final String? baseUrl;
  final Future<bool> Function()? onEdit;
  final Future<bool> Function()? onDelete;

  const PengajarMateriDetailScreen({
    super.key,
    required this.materi,
    this.isGuru = false,
    this.controller,
    this.jenjang = '',
    this.baseUrl,
    this.onEdit,
    this.onDelete,
  });

  @override
  State<PengajarMateriDetailScreen> createState() =>
      _PengajarMateriDetailScreenState();
}

class _PengajarMateriDetailScreenState
    extends State<PengajarMateriDetailScreen> {
  static const _baseModes = ['Tabel', 'Diagram', 'Ilustrasi'];
  static const _modes = ['Tabel', 'Diagram', 'Ilustrasi', 'Kombinasi'];
  static const _maxHistoryMessages = 20;

  bool _showAi = false;
  bool _loadingAi = false;
  bool _gunakanModelGratis = false;
  String _loadingLabel = 'AI sedang menyiapkan jawaban...';
  final _textController = TextEditingController();
  final _scrollController = ScrollController();
  final Set<String> _selectedModes = {};
  final List<({String role, String content, LampiranItem? attachment})>
  _messages = [];

  bool get _usesImageMode =>
      _selectedModes.contains('Ilustrasi') ||
      _selectedModes.contains('Kombinasi');

  bool get _effectiveFreeModel => !_usesImageMode && _gunakanModelGratis;

  List<String> get _summarizableDocumentPaths {
    const supportedExts = {'pdf', 'docx', 'txt', 'csv'};
    return [
      for (final item in widget.materi.lampiran)
        if (!item.isLink &&
            item.targetUrl != null &&
            supportedExts.contains(
              extractLampiranExtension(
                item.name.isNotEmpty ? item.name : item.targetUrl!,
              ),
            ))
          item.targetUrl!,
    ];
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    });
  }

  void _toggleMode(String label) {
    setState(() {
      if (label == 'Kombinasi') {
        if (_selectedModes.contains('Kombinasi')) {
          _selectedModes.clear();
        } else {
          _selectedModes.addAll(_modes);
        }
      } else {
        if (_selectedModes.contains(label)) {
          _selectedModes.remove(label);
          _selectedModes.remove('Kombinasi');
        } else {
          _selectedModes.add(label);
          if (_baseModes.every(_selectedModes.contains)) {
            _selectedModes.add('Kombinasi');
          }
        }
      }
      if (_usesImageMode) {
        _gunakanModelGratis = false;
      }
    });
  }

  bool _isSummarizeIntent(String text) {
    final lower = text.toLowerCase();
    return RegExp(
      r'\b(ringkas\w*|rangkum\w*|kesimpulan\w*|inti\s+materi|poin[\s-]+poin\s+penting|pokok\s+bahasan|isi\s+(dokumen|pdf|file|lampiran))\b',
    ).hasMatch(lower);
  }

  Future<void> _ringkasDokumenAi({String? customPrompt}) async {
    final ctrl = widget.controller;
    if (ctrl == null || _loadingAi) return;
    final docPaths = _summarizableDocumentPaths;
    FocusScope.of(context).unfocus();

    final userMessage = (customPrompt != null && customPrompt.trim().isNotEmpty)
        ? customPrompt.trim()
        : (docPaths.isNotEmpty
              ? 'Ringkas dokumen materi "${widget.materi.title}"'
              : 'Ringkas materi "${widget.materi.title}"');

    setState(() {
      _loadingAi = true;
      _loadingLabel = docPaths.isNotEmpty
          ? 'AI sedang meringkas dokumen materi...'
          : 'AI sedang meringkas materi...';
      _messages.add((role: 'user', content: userMessage, attachment: null));
      if (customPrompt != null) {
        _textController.clear();
      }
    });
    _scrollToBottom();

    if (docPaths.isEmpty) {
      final isiMateri = [
        widget.materi.title.trim(),
        widget.materi.description.trim(),
      ].where((s) => s.isNotEmpty).join('\n\n');
      final (jawaban, err) = await ctrl.chatAi(
        pesan: customPrompt?.trim().isNotEmpty == true
            ? customPrompt!.trim()
            : 'Ringkas materi "${widget.materi.title}" beserta poin-poin pentingnya secara lengkap.',
        isiMateri: isiMateri,
        jenjang: widget.jenjang,
        gunakanModelGratis: _effectiveFreeModel,
      );
      if (!mounted) return;
      if (err != null || jawaban == null) {
        setState(() {
          _loadingAi = false;
          if (_messages.isNotEmpty && _messages.last.role == 'user') {
            _messages.removeLast();
          }
          if (customPrompt != null) {
            _textController.text = customPrompt;
          }
        });
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text(err ?? 'Gagal meringkas materi dengan AI')),
          );
        return;
      }
      setState(() {
        _loadingAi = false;
        _messages.add((role: 'assistant', content: jawaban, attachment: null));
      });
      _scrollToBottom();
      return;
    }

    final (res, err) = await ctrl.ringkasDokumenAi(
      lampiranPaths: docPaths,
      judul: widget.materi.title.trim(),
      deskripsiMateri: widget.materi.description.trim(),
      fokus: customPrompt?.trim() ?? '',
      jenjang: widget.jenjang,
      diagram: _selectedModes.contains('Diagram'),
      gunakanModelGratis: _effectiveFreeModel,
    );
    if (!mounted) return;

    if (err != null || res == null) {
      setState(() {
        _loadingAi = false;
        if (_messages.isNotEmpty && _messages.last.role == 'user') {
          _messages.removeLast();
        }
        if (customPrompt != null) {
          _textController.text = customPrompt;
        }
      });
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(err ?? 'Gagal meringkas dokumen dengan AI')),
        );
      return;
    }

    final summary = res.judul.isNotEmpty && !res.jawaban.contains(res.judul)
        ? '**${res.judul}**\n\n${res.jawaban}'
        : res.jawaban;
    setState(() {
      _loadingAi = false;
      _messages.add((
        role: 'assistant',
        content: summary,
        attachment: res.file,
      ));
    });
    _scrollToBottom();
  }

  String _normalizeChatMarkdown(String raw) {
    return raw
        .replaceAll(RegExp(r'\$\\rightarrow\$|\\rightarrow'), '→')
        .replaceAll(RegExp(r'\$\\leftarrow\$|\\leftarrow'), '←')
        .replaceAll(RegExp(r'\$\\downarrow\$|\\downarrow'), '↓')
        .replaceAll(RegExp(r'\$\\uparrow\$|\\uparrow'), '↑')
        .replaceAll(RegExp(r'\$\\leftrightarrow\$|\\leftrightarrow'), '↔')
        .replaceAll(RegExp(r'\$\\Rightarrow\$|\\Rightarrow'), '⇒');
  }

  Future<void> _sendAi({String? overridePrompt}) async {
    final typed = (overridePrompt ?? _textController.text).trim();
    final active = _selectedModes.where((m) => m != 'Kombinasi').toList();
    final useVisualExplain = active.isNotEmpty;
    final q = typed.isNotEmpty
        ? typed
        : (useVisualExplain
              ? 'Jelaskan materi "${widget.materi.title}" menggunakan ${active.join(', ')}'
              : '');
    if (q.isEmpty || _loadingAi) return;
    FocusScope.of(context).unfocus();

    final ctrl = widget.controller;
    if (ctrl == null) {
      final modeText = active.isEmpty ? 'penjelasan ringkas' : active.join(', ');
      setState(() {
        _messages.add((role: 'user', content: q, attachment: null));
        _messages.add((
          role: 'assistant',
          content: 'Ringkasan AI ($modeText) untuk pertanyaan:\n"$q"',
          attachment: null,
        ));
        _textController.clear();
      });
      _scrollToBottom();
      return;
    }

    if (!useVisualExplain &&
        _summarizableDocumentPaths.isNotEmpty &&
        _isSummarizeIntent(q)) {
      await _ringkasDokumenAi(customPrompt: q);
      return;
    }

    final historySlice = _messages.length > _maxHistoryMessages
        ? _messages.sublist(_messages.length - _maxHistoryMessages)
        : _messages;
    final riwayat = [
      for (final m in historySlice) {'role': m.role, 'content': m.content},
    ];

    setState(() {
      _loadingAi = true;
      _loadingLabel = useVisualExplain
          ? 'AI sedang membuat penjelasan visual (${active.join(', ')})...'
          : 'AI sedang menyiapkan jawaban...';
      _messages.add((role: 'user', content: q, attachment: null));
      _textController.clear();
    });
    _scrollToBottom();

    final isiMateri = [
      widget.materi.title.trim(),
      widget.materi.description.trim(),
    ].where((s) => s.isNotEmpty).join('\n\n');
    final lampiranPaths = [
      for (final item in widget.materi.lampiran)
        if (!item.isLink && item.targetUrl != null) item.targetUrl!,
    ];

    if (useVisualExplain) {
      final (res, err) = await ctrl.explainMateriAi(
        pertanyaan: q,
        deskripsiMateri: widget.materi.description.trim(),
        isiMateri: isiMateri,
        lampiranPaths: lampiranPaths,
        jenjang: widget.jenjang,
        tabel: _selectedModes.contains('Tabel'),
        diagram: _selectedModes.contains('Diagram'),
        ilustrasi: _selectedModes.contains('Ilustrasi'),
        kombinasi: _selectedModes.contains('Kombinasi'),
        gunakanModelGratis: _effectiveFreeModel,
      );
      if (!mounted) return;
      if (err != null || res == null) {
        setState(() {
          _loadingAi = false;
          if (_messages.isNotEmpty && _messages.last.role == 'user') {
            _messages.removeLast();
          }
          if (overridePrompt == null) {
            _textController.text = q;
          }
        });
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text(err ?? 'Gagal membuat penjelasan visual AI')),
          );
        return;
      }

      final summary = res.judul.isNotEmpty && !res.jawaban.contains(res.judul)
          ? '**${res.judul}**\n\n${res.jawaban}'
          : res.jawaban;
      setState(() {
        _loadingAi = false;
        _selectedModes.clear();
        _messages.add((
          role: 'assistant',
          content: summary,
          attachment: res.file,
        ));
      });
      _scrollToBottom();
      return;
    }

    final (jawaban, err) = await ctrl.chatAi(
      pesan: q,
      isiMateri: isiMateri,
      lampiranPaths: lampiranPaths,
      jenjang: widget.jenjang,
      modes: active,
      riwayat: riwayat,
      gunakanModelGratis: _effectiveFreeModel,
    );
    if (!mounted) return;

    if (err != null || jawaban == null) {
      setState(() {
        _loadingAi = false;
        if (_messages.isNotEmpty && _messages.last.role == 'user') {
          _messages.removeLast();
        }
        _textController.text = q;
      });
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(err ?? 'Gagal mendapatkan jawaban AI')),
        );
      return;
    }

    setState(() {
      _loadingAi = false;
      _messages.add((role: 'assistant', content: jawaban, attachment: null));
    });
    _scrollToBottom();
  }

  Future<void> _openMarkdownLink(String? href) async {
    if (href == null || href.trim().isEmpty) return;
    final uri = Uri.tryParse(href.trim());
    if (uri == null || (uri.scheme != 'http' && uri.scheme != 'https')) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  MarkdownStyleSheet _markdownStyle(BuildContext context) {
    final base = const TextStyle(
<<<<<<< HEAD
      fontSize: 15.5,
=======
      fontSize: 14.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
      height: 1.55,
      color: AppColors.text,
    );
    return MarkdownStyleSheet.fromTheme(Theme.of(context)).copyWith(
      p: base,
<<<<<<< HEAD
      h1: base.copyWith(fontSize: 21, fontWeight: FontWeight.w700),
      h2: base.copyWith(fontSize: 19, fontWeight: FontWeight.w700),
      h3: base.copyWith(fontSize: 17, fontWeight: FontWeight.w600),
=======
      h1: base.copyWith(fontSize: 19, fontWeight: FontWeight.w700),
      h2: base.copyWith(fontSize: 17, fontWeight: FontWeight.w700),
      h3: base.copyWith(fontSize: 15.5, fontWeight: FontWeight.w600),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
      strong: base.copyWith(fontWeight: FontWeight.w700),
      em: base.copyWith(fontStyle: FontStyle.italic),
      listBullet: base,
      blockquote: base.copyWith(color: AppColors.secondaryText),
      blockquoteDecoration: BoxDecoration(
        color: AppColors.color1.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: const Border(
          left: BorderSide(color: AppColors.color1, width: 3),
        ),
      ),
      code: base.copyWith(
        fontFamily: 'monospace',
<<<<<<< HEAD
        fontSize: 14.5,
=======
        fontSize: 13,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
        backgroundColor: Colors.black.withValues(alpha: 0.05),
      ),
      codeblockDecoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: Colors.black12),
      ),
      tableHead: base.copyWith(fontWeight: FontWeight.w600),
      tableBody: base,
      tableBorder: TableBorder.all(color: Colors.black12, width: 1),
      tableCellsPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      a: base.copyWith(
        color: AppColors.color1,
        decoration: TextDecoration.underline,
      ),
    );
  }

  Future<void> _handleEdit() async {
    final onEdit = widget.onEdit;
    if (onEdit == null) return;
    final edited = await onEdit();
    if (edited && mounted) {
      setState(() {});
    }
  }

  Future<void> _handleDelete() async {
    final onDelete = widget.onDelete;
    if (onDelete == null) return;
    final deleted = await onDelete();
    if (deleted && mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final materi = widget.materi;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isTwoColumn =
            constraints.maxWidth >= ResponsiveBreakpoints.medium && _showAi;
        final h = responsiveHorizontalInset(
          constraints.maxWidth,
          maxWidth: isTwoColumn ? 1120 : 800,
        );

        final detailColumn = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MaterialDetailHeader(
              categoryLabel: 'Materi',
              categoryIcon: Icons.menu_book_outlined,
              accentColor: AppColors.color1,
              title: materi.title,
              secondaryBadge: widget.jenjang.trim().isNotEmpty
                  ? widget.jenjang.trim()
                  : null,
              metaItems: [
                DetailHeaderMeta(
                  icon: Icons.schedule_outlined,
                  label:
                      'Pengajar • ${formatTanggal(materi.postedAt)} • ${formatJam(materi.postedAt)}',
                ),
                if (materi.lampiran.isNotEmpty)
                  DetailHeaderMeta(
                    icon: Icons.attach_file_rounded,
                    label: '${materi.lampiran.length} lampiran',
                  ),
              ],
            ),
            if (materi.description.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                materi.description,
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
            const SizedBox(height: 16),
            for (final item in materi.lampiran) ...[
              FileCard.fromItem(
                item,
                baseUrl: widget.baseUrl ?? widget.controller?.baseUrl,
              ),
              const SizedBox(height: 12),
            ],
            if (!_showAi) ...[
              const SizedBox(height: 6),
              ElevatedButton(
                onPressed: () => setState(() => _showAi = true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.color1,
                  foregroundColor: Colors.white,
                  elevation: AppTheme.cardElevation,
                  shadowColor: AppTheme.shadowColor,
                  side: AppTheme.thinBorderSide,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                  ),
                  padding: const EdgeInsets.fromLTRB(22, 12, 14, 12),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        'Bantuan AI',
                        style: TextStyle(
<<<<<<< HEAD
                          fontSize: 15.5,
=======
                          fontSize: 14.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.chevron_right, size: 20),
                  ],
                ),
              ),
            ],
          ],
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: alignedBackTitlePadding(h),
              child: Row(
                children: [
                  const Expanded(child: BackTitleRow(title: 'Detail Materi')),
                  if (widget.isGuru && widget.onEdit != null)
                    IconButton(
                      tooltip: 'Edit materi',
                      onPressed: _handleEdit,
                      icon: const Icon(
                        Icons.edit_outlined,
                        color: AppColors.text,
                      ),
                    ),
                  if (widget.isGuru && widget.onDelete != null)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: IconButton(
                        tooltip: 'Hapus materi',
                        onPressed: _handleDelete,
                        icon: Icon(
                          Icons.delete_outline,
                          color: Colors.red.shade600,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: isTwoColumn
                  ? Padding(
                      padding: EdgeInsets.fromLTRB(h, 4, h, 0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 5,
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.only(bottom: 24),
                              child: detailColumn,
                            ),
                          ),
                          const SizedBox(width: 24),
                          Expanded(
                            flex: 5,
                            child: SingleChildScrollView(
                              controller: _scrollController,
                              padding: const EdgeInsets.only(bottom: 24),
                              child: _buildAiSection(showDivider: false),
                            ),
                          ),
                        ],
                      ),
                    )
                  : SingleChildScrollView(
                      controller: _scrollController,
                      padding: EdgeInsets.fromLTRB(h, 4, h, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          detailColumn,
                          if (_showAi) ...[
                            const SizedBox(height: 6),
                            _buildAiSection(),
                          ],
                        ],
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildAiSection({bool showDivider = true}) {
    final canSend = _textController.text.trim().isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showDivider) ...[
          Divider(
            height: 1,
            thickness: 1,
            color: AppColors.secondaryText.withValues(alpha: 0.3),
          ),
          const SizedBox(height: 20),
        ],
        const Text(
          'Bantuan AI',
          style: TextStyle(
<<<<<<< HEAD
            fontSize: 22,
=======
            fontSize: 20,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
            fontWeight: FontWeight.w700,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Apakah anda kebingungan?\nPilih bantuan yang diinginkan',
          style: TextStyle(
<<<<<<< HEAD
            fontSize: 15.5,
=======
            fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
            fontWeight: FontWeight.w600,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final label in _modes)
              ElevatedButton(
                onPressed: _loadingAi ? null : () => _toggleMode(label),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _selectedModes.contains(label)
                      ? AppColors.color1
                      : AppColors.card,
                  foregroundColor: _selectedModes.contains(label)
                      ? Colors.white
                      : AppColors.text,
                  elevation: AppTheme.cardElevation,
                  shadowColor: AppTheme.shadowColor,
                  side: AppTheme.thinBorderSide,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  minimumSize: const Size(0, 38),
                  textStyle: const TextStyle(
<<<<<<< HEAD
                    fontSize: 14.5,
=======
                    fontSize: 13.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                    fontWeight: FontWeight.w600,
                  ),
                ),
                child: Text(label),
              ),
          ],
        ),
        if (_selectedModes.isNotEmpty || widget.controller != null) ...[
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (_selectedModes.isNotEmpty)
                FilledButton.icon(
                  key: const Key('pengajar_ai_visual_explain_button'),
                  onPressed: _loadingAi ? null : () => _sendAi(),
                  icon: const Icon(Icons.auto_awesome, size: 16),
                  label: Text(
                    'Buat Bantuan (${_selectedModes.where((m) => m != 'Kombinasi').join(', ')})',
<<<<<<< HEAD
                    style: const TextStyle(fontSize: 14.5),
=======
                    style: const TextStyle(fontSize: 13.5),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                  ),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(0, 38),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                    ),
                  ),
                ),
              if (widget.controller != null)
                ElevatedButton.icon(
                  key: const Key('pengajar_ai_ringkas_dokumen_button'),
                  onPressed: _loadingAi ? null : () => _ringkasDokumenAi(),
                  style: AppTheme.softCompactButton,
                  icon: const Icon(Icons.summarize_outlined, size: 17),
                  label: Text(
                    _summarizableDocumentPaths.isNotEmpty
                        ? 'Ringkas Dokumen AI'
                        : 'Ringkas Materi AI',
<<<<<<< HEAD
                    style: const TextStyle(fontSize: 14.5),
=======
                    style: const TextStyle(fontSize: 13.5),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                  ),
                ),
            ],
          ),
        ],
        const SizedBox(height: 8),
        Row(
          children: [
            Switch(
              key: const Key('pengajar_materi_ai_free_model_switch'),
              value: _effectiveFreeModel,
              onChanged: (_loadingAi || _usesImageMode)
                  ? null
                  : (v) => setState(() => _gunakanModelGratis = v),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                _usesImageMode
                    ? 'Model AI gratis (nonaktif untuk Ilustrasi/Kombinasi)'
                    : 'Gunakan model AI gratis',
                style: TextStyle(
<<<<<<< HEAD
                  fontSize: 14.5,
=======
                  fontSize: 13.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                  color: _usesImageMode
                      ? AppColors.secondaryText
                      : AppColors.text,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Expanded(
              child: Text(
                'Atau tanyakan melalui chat',
                style: TextStyle(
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
            if (_messages.isNotEmpty && !_loadingAi)
              TextButton.icon(
                key: const Key('pengajar_ai_chat_reset_button'),
                onPressed: () {
                  setState(() {
                    _messages.clear();
                    _textController.clear();
                  });
                },
                icon: const Icon(Icons.refresh, size: 16),
<<<<<<< HEAD
                label: const Text('Reset Chat', style: TextStyle(fontSize: 14.5)),
=======
                label: const Text('Reset Chat', style: TextStyle(fontSize: 13)),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        for (final msg in _messages) ...[
          if (msg.role == 'user')
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: AppTheme.cardDecoration(color: AppColors.color1),
              child: Text(
                msg.content,
                style: const TextStyle(
                  color: Colors.white,
<<<<<<< HEAD
                  fontSize: 15.5,
=======
                  fontSize: 14.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          else
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: AppTheme.cardDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MarkdownBody(
                    data: _normalizeChatMarkdown(msg.content),
                    selectable: true,
                    styleSheet: _markdownStyle(context),
                    onTapLink: (_, href, _) => _openMarkdownLink(href),
                  ),
                  if (msg.attachment != null) ...[
                    const SizedBox(height: 12),
                    FileCard.fromItem(
                      msg.attachment!,
                      baseUrl: widget.baseUrl ?? widget.controller?.baseUrl,
                    ),
                  ],
                ],
              ),
            ),
          const SizedBox(height: 12),
        ],
        if (_loadingAi) ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: AppTheme.cardDecoration(),
            child: Row(
              children: [
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    _loadingLabel,
                    style: const TextStyle(
<<<<<<< HEAD
                      fontSize: 15.5,
=======
                      fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                      color: AppColors.secondaryText,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
        Material(
          elevation: AppTheme.cardElevation,
          shadowColor: AppTheme.shadowColor,
          color: AppColors.card,
          shape: AppTheme.cardShape(),
          clipBehavior: Clip.antiAlias,
          child: TextField(
            key: const Key('pengajar_ai_chat_input'),
            controller: _textController,
            enabled: !_loadingAi,
            minLines: 1,
            maxLines: 4,
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _sendAi(),
            textInputAction: TextInputAction.send,
<<<<<<< HEAD
            style: const TextStyle(fontSize: 15.5, color: AppColors.text),
=======
            style: const TextStyle(fontSize: 14.5, color: AppColors.text),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
            decoration: InputDecoration(
              hintText: _messages.isEmpty
                  ? 'Tanyakan sesuatu dari materi'
                  : 'Lanjutkan percakapan...',
              hintStyle: const TextStyle(
<<<<<<< HEAD
                fontSize: 15.5,
=======
                fontSize: 14.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                color: AppColors.secondaryText,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                borderSide: AppTheme.thinBorderSide,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                borderSide: AppTheme.thinBorderSide,
              ),
              suffixIcon: IconButton(
                key: const Key('pengajar_ai_chat_send_button'),
                onPressed: (canSend && !_loadingAi) ? _sendAi : null,
                icon: Icon(
                  Icons.send_outlined,
                  color: (canSend && !_loadingAi)
                      ? AppColors.color1
                      : AppColors.secondaryText,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
