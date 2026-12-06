import 'package:flutter/foundation.dart';
import '../../features/home/models/class_model.dart';
import '../constants/app_assets.dart';

class ClassStore extends ChangeNotifier {
  // Hanya ada SATU papan pengumuman. Dipanggil lewat ClassStore.instance
  ClassStore._();
  static final ClassStore instance = ClassStore._();

  // Kelas yang sudah diikuti: kode kelas -> data kelasnya
  final Map<String, ClassModel> _joined = {};

  List<ClassModel> get joinedClasses => _joined.values.toList();

  // Kelas yang diajar (menunggu desain pengajar), sementara kosong
  List<ClassModel> get teachingClasses => [];

  // DATA SEMENTARA: pura-pura "kelas yang ada di server", dicari lewat kode.
  // Nanti bagian ini diganti pengecekan ke backend.
  static final Map<String, ClassModel> _dummyServer = {
    '32hc3s': ClassModel(
      title: 'Mapel 1',
      grade: 'Kelas X',
      teacher: 'Guru 1',
      imagePath: AppAssets.covers[0],
    ),
    'mapel2': ClassModel(
      title: 'Mapel 2',
      grade: 'Kelas X',
      teacher: 'Guru 2',
      imagePath: AppAssets.covers[1],
    ),
    'mapel3': ClassModel(
      title: 'Mapel 3',
      grade: 'Kelas X',
      teacher: 'Guru 3',
      imagePath: AppAssets.covers[2],
    ),
    'mapel4': ClassModel(
      title: 'Mapel 4',
      grade: 'Kelas X',
      teacher: 'Guru 4',
      imagePath: AppAssets.covers[3],
    ),
  };

  // Mencoba bergabung. true = berhasil, false = kode salah / sudah bergabung.
  bool joinByCode(String code) {
    final key = code.toLowerCase();
    final found = _dummyServer[key];

    if (found == null) return false; // kode tidak ada
    if (_joined.containsKey(key)) return false; // sudah pernah bergabung

    _joined[key] = found;
    notifyListeners(); // kabari semua halaman: "ada perubahan!"
    return true;
  }

  // Keluar dari kelas (dipakai nanti di menu "Batalkan Pendaftaran")
  void leaveClass(ClassModel classModel) {
    _joined.removeWhere((_, value) => value == classModel);
    notifyListeners();
  }
}