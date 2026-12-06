import 'package:flutter/foundation.dart';
import '../../features/kelas/models/tugas_model.dart';
import 'dummy_tugas.dart';
import '../../features/kelas/models/lampiran_model.dart';

/// Papan pengumuman bersama untuk semua tugas.
/// Daftar tugas dan halaman detail membaca dari sini, jadi kalau status
/// berubah di satu tempat, tempat lain ikut berubah.
class TugasStore extends ChangeNotifier {
  TugasStore._();
  static final TugasStore instance = TugasStore._();

  // Sementara diisi data pura-pura. Nanti diambil dari backend.
  final List<TugasModel> _items = dummyTugas();

  List<TugasModel> get items => List.unmodifiable(_items);

  // Mencari satu tugas lewat id-nya. Kosong (null) kalau tidak ketemu.
  TugasModel? byId(String id) {
    for (final tugas in _items) {
      if (tugas.id == id) return tugas;
    }
    return null;
  }

  void updateStatus(String id, TugasStatus status) {
    final index = _items.indexWhere((t) => t.id == id);
    if (index == -1) return;

    _items[index] = _items[index].copyWith(status: status);
    notifyListeners(); // kabari semua halaman: "ada perubahan!"
  }
    // Menyerahkan tugas: lampiran baru ditambahkan, status ditentukan otomatis.
  // Lewat tenggat = Terlambat, belum lewat = Dikumpulkan.
  void submit(String id, List<LampiranModel> added) {
    final index = _items.indexWhere((t) => t.id == id);
    if (index == -1) return;

    final current = _items[index];
    final isLate = DateTime.now().isAfter(current.dueDate);

    _items[index] = current.copyWith(
      status: isLate ? TugasStatus.terlambat : TugasStatus.dikumpulkan,
      lampiran: [...current.lampiran, ...added],
    );
    notifyListeners();
  }
}