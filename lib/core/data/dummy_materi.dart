import '../../features/kelas/models/materi_model.dart';

/// DATA SEMENTARA untuk uji tampilan. Nanti diganti data dari backend.
/// Semua kelas sementara memakai daftar yang sama.
List<MateriModel> dummyMateri() {
  const titles = [
    'Syntax PHP',
    'Variabel dan Tipe Data',
    'Statement Control',
    'Function',
    'Array',
    'Form Handling',
    'Session dan Cookie',
    'Koneksi Database',
    'CRUD dengan MySQL',
  ];

  return List.generate(
    titles.length,
    (i) => MateriModel(
      title: titles[i],
      author: 'Joko Sutoyo',
      postedAt: DateTime(2026, 8, 9 - i, 13, 0), // makin lama makin lawas
      description:
          'Isi rencana pengembangan dan model worksheet yang akan dilakukan sesuai kelompok',
      fileName: 'Modul 0${i + 1} ${titles[i]}.pdf',
      fileType: 'PDF',
    ),
  );
}