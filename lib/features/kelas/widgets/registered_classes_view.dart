import 'package:flutter/material.dart';
import '../../../core/data/class_store.dart';
import '../../../core/widgets/page_frame.dart';
import '../../home/models/class_model.dart';
import '../../home/widgets/empty_class_view.dart';
import '../class_detail_page.dart';
import 'join_class_view.dart';
import 'joined_classes_view.dart';

/// Isi halaman daftar kelas: dipakai bersama oleh Beranda dan Kelas.
/// Mengurus form gabung kelas, kondisi kosong, dan daftar kelas.
class RegisteredClassesView extends StatefulWidget {
  final String breadcrumbRoot; // 'Beranda' atau 'Kelas': awal jejak breadcrumb
  final String emptyMessage; // teks saat belum punya kelas
  final String? emptyHint; // teks tebal di bawahnya, boleh kosong
  final VoidCallback? onAddClass; // kosong = tombol Tambah Kelas tidak tampil
  final Widget? listTopBar; // pengganti baris judul bawaan, boleh kosong

  const RegisteredClassesView({
    super.key,
    required this.breadcrumbRoot,
    required this.emptyMessage,
    this.emptyHint,
    this.onAddClass,
    this.listTopBar,
  });

  @override
  State<RegisteredClassesView> createState() => _RegisteredClassesViewState();
}

class _RegisteredClassesViewState extends State<RegisteredClassesView> {
  bool _isJoining = false; // sakelar: true = sedang di form "Gabung ke kelas"

  void _openJoinForm() => setState(() => _isJoining = true);
  void _closeJoinForm() => setState(() => _isJoining = false);

  // Buka detail kelas. Breadcrumb jadi: [Beranda/Kelas, nama kelas]
  void _openClass(ClassModel data) {
    final trail = [widget.breadcrumbRoot, data.title];
    openPage(
      context,
      breadcrumb: trail,
      page: ClassDetailPage(classData: data, breadcrumb: trail),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 1) Sedang membuka form
    if (_isJoining) {
      return JoinClassView(onCancel: _closeJoinForm, onJoined: _closeJoinForm);
    }

    // 2) & 3) Pasang telinga ke ClassStore, lalu pilih kosong atau daftar
    return ListenableBuilder(
      listenable: ClassStore.instance,
      builder: (context, _) {
        final classes = ClassStore.instance.joinedClasses;

        if (classes.isEmpty) {
          return EmptyClassView(
            message: widget.emptyMessage,
            hint: widget.emptyHint,
            onJoinClass: _openJoinForm,
            onAddClass: widget.onAddClass,
          );
        }

        return JoinedClassesView(
          classes: classes,
          onJoinClass: _openJoinForm,
          onOpenClass: _openClass,
          topBar: widget.listTopBar,
        );
      },
    );
  }
}
