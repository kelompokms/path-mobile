/// JAWABAN PURA-PURA untuk uji tampilan.
/// Nanti fungsi ini diganti panggilan ke backend.
Future<String> dummyAiAnswer(String question, String? mode) async {
  // Pura-pura menunggu server selama 1,2 detik
  await Future.delayed(const Duration(milliseconds: 1200));

  final bentuk = mode ?? 'penjelasan biasa';
  final bagian = List.generate(
    6,
    (i) => 'Bagian ${i + 1}\n'
        '• Poin pertama dari jawaban contoh ini.\n'
        '• Poin kedua dari jawaban contoh ini, dibuat agak panjang supaya '
        'terlihat bagaimana teks turun ke baris berikutnya.',
  );

  return 'Ini jawaban contoh untuk pertanyaan Anda.\n'
      'Bentuk bantuan yang dipilih: $bentuk.\n\n'
      '${bagian.join('\n\n')}';
}   