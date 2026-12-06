import '../../features/kelas/models/tugas_model.dart';

/// DATA SEMENTARA untuk uji tampilan. Nanti diganti data dari backend.
List<TugasModel> dummyTugas() {
  final now = DateTime.now();
  const description =
      'Isi rencana pengembangan dan model worksheet yang akan dilakukan sesuai kelompok';

  const assignedTitles = [
    'Praktikum Laravel',
    'Praktikum Blade Template',
    'Praktikum Migration',
    'Praktikum Eloquent',
    'Praktikum Validasi Form',
    'Praktikum Autentikasi',
  ];

  const missingTitles = [
    'Praktikum PHP Dasar',
    'Praktikum Form Handling',
    'Praktikum Session',
  ];

  // Tenggat di masa depan: masuk bagian Assigned
  final assigned = List.generate(
    assignedTitles.length,
    (i) => TugasModel(
      id: 'assigned-$i',
      title: assignedTitles[i],
      author: 'Joko Sutoyo',
      postedAt: DateTime(2026, 8, 9 - i, 13, 0),
      dueDate: now.add(Duration(days: 7 + i)),
      points: 100,
      description: description,
      status: TugasStatus.ditugaskan,
    ),
  );

  // Tenggat sudah lewat dan belum dikumpulkan: masuk bagian Missing
  final missing = List.generate(
    missingTitles.length,
    (i) => TugasModel(
      id: 'missing-$i',
      title: missingTitles[i],
      author: 'Joko Sutoyo',
      postedAt: DateTime(2026, 7, 30 - i, 13, 0),
      dueDate: now.subtract(Duration(days: 3 + i)),
      points: 100,
      description: description,
      status: TugasStatus.ditugaskan,
    ),
  );

  return [...assigned, ...missing];
}
