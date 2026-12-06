import 'package:flutter/material.dart';
import '../../../core/data/dummy_ai.dart';

class AiHelpSection extends StatefulWidget {
  const AiHelpSection({super.key});

  @override
  State<AiHelpSection> createState() => _AiHelpSectionState();
}

class _AiHelpSectionState extends State<AiHelpSection> {
  static const _modes = ['Tabel', 'Diagram', 'Ilustrasi', 'Kombinasi'];
  static const _labelStyle = TextStyle(fontSize: 11, fontWeight: FontWeight.w600);

  final _controller = TextEditingController();
  String? _selectedMode; // bentuk bantuan yang dipilih, boleh kosong
  String? _question; // pertanyaan yang sudah dikirim
  String? _answer; // jawaban yang sudah datang
  bool _isLoading = false; // true = sedang menunggu jawaban

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final question = _controller.text.trim();
    if (question.isEmpty || _isLoading) return;

    FocusScope.of(context).unfocus(); // tutup keyboard
    setState(() {
      _question = question;
      _answer = null;
      _isLoading = true;
    });

    final answer = await dummyAiAnswer(question, _selectedMode);

    // Kalau halaman sudah ditutup selama menunggu, jangan lanjut
    if (!mounted) return;
    setState(() {
      _answer = answer;
      _isLoading = false;
    });
  }

  void _askAgain() {
    setState(() {
      _question = null;
      _answer = null;
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(height: 1, thickness: 1),
        const SizedBox(height: 20),
        const Text(
          'Bantuan AI',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        const Text(
          'Apakah anda kebingungan?\nPilih bantuan yang diinginkan',
          style: _labelStyle,
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _modes.map(_buildChip).toList(),
        ),
        const SizedBox(height: 16),
        const Text('Atau tanyakan melalui chat', style: _labelStyle),
        const SizedBox(height: 8),
        _buildChatArea(),
      ],
    );
  }

  // Satu pilihan bantuan: biru kalau dipilih, putih berbayang kalau tidak
  Widget _buildChip(String label) {
    final selected = _selectedMode == label;
    final primary = Theme.of(context).colorScheme.primary;

    return ElevatedButton(
      // tekan lagi pilihan yang sama = batal memilih
      onPressed: () => setState(() => _selectedMode = selected ? null : label),
      style: ElevatedButton.styleFrom(
        backgroundColor: selected ? primary : Colors.white,
        foregroundColor: selected ? Colors.white : Colors.black,
        elevation: 3,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        minimumSize: const Size(0, 32),
        textStyle: const TextStyle(fontSize: 11),
      ),
      child: Text(label),
    );
  }

  // Sebelum bertanya: kolom ketik. Sesudah bertanya: gelembung + jawaban.
  Widget _buildChatArea() {
    if (_question == null) return _buildInput();

    final primary = Theme.of(context).colorScheme.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Gelembung biru berisi pertanyaan
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            _question!,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (_isLoading)
          const Row(
            children: [
              SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              SizedBox(width: 10),
              Text('Menyiapkan jawaban...', style: TextStyle(fontSize: 11)),
            ],
          )
        else ...[
          // Kartu jawaban
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.black26),
            ),
            child: Text(
              _answer ?? '',
              style: const TextStyle(fontSize: 11, height: 1.5),
            ),
          ),
          const SizedBox(height: 8),
          TextButton(onPressed: _askAgain, child: const Text('Tanya lagi')),
        ],
      ],
    );
  }

  Widget _buildInput() {
    final canSend = _controller.text.trim().isNotEmpty;

    return Material(
      elevation: 3,
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: TextField(
        controller: _controller,
        onChanged: (_) => setState(() {}), // supaya ikon kirim ikut berubah
        onSubmitted: (_) => _send(),
        textInputAction: TextInputAction.send,
        style: const TextStyle(fontSize: 12),
        decoration: InputDecoration(
          hintText: 'Tanyakan sesuatu dari materi',
          hintStyle: const TextStyle(fontSize: 11, color: Colors.black45),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.black12),
          ),
          suffixIcon: IconButton(
            onPressed: canSend ? _send : null,
            icon: const Icon(Icons.send_outlined),
          ),
        ),
      ),
    );
  }
}