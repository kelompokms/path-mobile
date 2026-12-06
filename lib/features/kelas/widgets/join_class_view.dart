import 'package:flutter/material.dart';
import '../../../core/widgets/confirm_dialog.dart';
import 'package:flutter/services.dart';
import '../../../core/data/class_store.dart';
import '../../../core/theme/app_button_styles.dart';

class JoinClassView extends StatefulWidget {
  final VoidCallback onCancel;
  final VoidCallback onJoined;

  const JoinClassView({
    super.key,
    required this.onCancel,
    required this.onJoined,
  });

  @override
  State<JoinClassView> createState() => _JoinClassViewState();
}

class _JoinClassViewState extends State<JoinClassView> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final code = _controller.text.trim();
    final isFormatOk = RegExp(r'^[a-zA-Z0-9]{5,8}$').hasMatch(code);

    // joinByCode: cari kodenya, tambahkan kelasnya kalau ada.
    // Hasilnya true kalau berhasil.
    if (isFormatOk && ClassStore.instance.joinByCode(code)) {
      widget.onJoined();
    } else {
      _showError();
    }
  }

  void _showError() {
    showInfoDialog(
      context,
      title: 'Terjadi error',
      message:
          'Tidak dapat bergabung ke kelas ini. Periksa kode dan akun, lalu coba lagi.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              'Gabung ke kelas',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Card(
            elevation: 3,
            color: Colors.white,
            surfaceTintColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Kode Kelas', style: textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    'Mintalah kode kelas kepada pengajar, lalu masukkan kode di sini',
                    style: textTheme.bodySmall,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _controller,
                    onChanged: (_) => setState(() {}),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9]')),
                      LengthLimitingTextInputFormatter(8),
                    ],
                    decoration: const InputDecoration(
                      hintText: 'Kode Kelas',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Untuk login menggunakan kode kelas',
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(
            '1. Gunakan akun yang diberi otorisasi',
            style: textTheme.bodySmall,
          ),
          Text(
            '2. Gunakan kode kelas yang terdiri dari 5-8 huruf atau angka, tanpa spasi atau simbol',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                onPressed: widget.onCancel,
                child: const Text('Batal'),
              ),
              const SizedBox(width: 16),
              FilledButton(
                onPressed: _controller.text.isNotEmpty ? _submit : null,
                child: const Text('Gabung Kelas'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
