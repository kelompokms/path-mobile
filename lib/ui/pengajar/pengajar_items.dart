import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_mobile/data/pengajar/pengajar_model.dart';
import 'package:path_mobile/ui/core/class_banner_widgets.dart';
import 'package:path_mobile/ui/core/class_card.dart';
import 'package:path_mobile/ui/pengajar/pengajar_controller.dart';
import 'package:path_mobile/utils/class_banner_helper.dart';
import 'package:path_mobile/utils/lampiran_helper.dart';

void copyPengajarText(BuildContext context, String text, String message) {
  Clipboard.setData(ClipboardData(text: text));
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

Future<ClassItem?> editKelasWithDialog(
  BuildContext context,
  ClassItem classData,
  PengajarController? controller,
) async {
  final currentBanner = ClassBannerManager.instance.resolveBannerForClass(
    classData.code,
    backendBanner: classData.banner,
    fallbackIndex: classData.coverIndex,
  );
  final result = await showEditKelasDialog(
    context,
    initialNama: classData.title,
    initialDeskripsi: classData.description,
    initialBanner: currentBanner,
  );
  if (result == null || !context.mounted) return null;

  final changedBanner =
      (result.banner != null && result.banner != currentBanner)
      ? result.banner
      : null;

  if (controller != null) {
    final (updated, err) = await controller.editKelas(
      classData.code,
      nama: result.nama,
      deskripsi: result.deskripsi,
      banner: changedBanner,
    );
    if (!context.mounted) return null;
    if (err != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(err)));
      return null;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Kelas berhasil diperbarui')),
      );
    if (updated != null) {
      return updated.toClassItem(
        teacher: classData.teacher,
        coverIndex: classData.coverIndex,
        banner: changedBanner ?? classData.banner,
      );
    }
  } else if (changedBanner != null) {
    await ClassBannerManager.instance.saveBannerForClass(
      classData.code,
      changedBanner,
    );
  }

  return classData.copyWith(
    title: result.nama,
    description: result.deskripsi,
    banner: changedBanner ?? classData.banner,
  );
}

Future<ClassItem?> changeKelasBannerWithDialog(
  BuildContext context,
  ClassItem classData,
  PengajarController? controller,
) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  final selectedBanner = await showClassBannerPickerDialog(
    context,
    classTitle: classData.title,
    kodeKelas: classData.code,
    currentBanner: classData.banner,
    baseUrl: controller?.baseUrl,
<<<<<<< HEAD
=======
    onUploadImage: controller?.uploadPostinganFiles,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
  );
  if (selectedBanner == null) return null;

  if (controller != null) {
    final err = await controller.updateBannerKelas(
      classData.code,
      selectedBanner,
      nama: classData.title,
      deskripsi: classData.description,
    );
    if (err != null) {
      messenger
        ?..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(err)));
      return null;
    }
    messenger
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Banner kelas berhasil diperbarui')),
      );
    final idx = controller.listKelas.indexWhere(
      (k) => k.kodeKelas == classData.code,
    );
    if (idx != -1) {
      return controller.listKelas[idx].toClassItem(
        teacher: classData.teacher,
        coverIndex: classData.coverIndex,
        banner: selectedBanner,
      );
    }
  } else {
    await ClassBannerManager.instance.saveBannerForClass(
      classData.code,
      selectedBanner,
    );
    messenger
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Banner kelas berhasil diperbarui')),
      );
  }

  return classData.copyWith(banner: selectedBanner);
}

class MateriPengajar {
  int? id;
  String title;
  String description;
  final DateTime postedAt;
  List<LampiranItem> lampiran;

  MateriPengajar({
    this.id,
    required this.title,
    required this.description,
    required this.postedAt,
    List<LampiranItem>? lampiran,
  }) : lampiran = lampiran ?? [];

  factory MateriPengajar.fromModel(PostinganModel model) {
    return MateriPengajar(
      id: model.id,
      title: model.judul,
      description: model.deskripsi,
      postedAt: model.dibuat,
      lampiran: List<LampiranItem>.from(model.lampiranItems),
    );
  }
}

class TugasPengajar {
  int? id;
  String title;
  String description;
  DateTime postedAt;
  DateTime? dueDate;
  final int points = 100;
  bool acceptSubmissions;
  List<LampiranItem> lampiran;
  final List<PengumpulanItem> pengumpulan;

  TugasPengajar({
    this.id,
    required this.title,
    required this.description,
    required this.postedAt,
    this.dueDate,
    this.acceptSubmissions = true,
    List<LampiranItem>? lampiran,
    List<PengumpulanItem>? pengumpulan,
  }) : lampiran = lampiran ?? [],
       pengumpulan = pengumpulan ?? [];

  factory TugasPengajar.fromModel(PostinganModel model) {
    return TugasPengajar(
      id: model.id,
      title: model.judul,
      description: model.deskripsi,
      postedAt: model.dibuat,
      dueDate: model.tenggatWaktu,
      acceptSubmissions: model.menerimaKiriman,
      lampiran: List<LampiranItem>.from(model.lampiranItems),
    );
  }
}

class PengumpulanStatus {
  static const diserahkan = 'Diserahkan';
  static const terlambat = 'Terlambat';
  static const belumMengumpulkan = 'Belum Mengumpulkan';
  static const tidakMengumpulkan = 'Tidak Mengumpulkan';
  static const sudahDinilai = 'Sudah Dinilai';

  static const all = [
    diserahkan,
    terlambat,
    belumMengumpulkan,
    tidakMengumpulkan,
    sudahDinilai,
  ];

  static const filters = ['Semua', ...all];

  static String normalize(String raw) {
    switch (raw) {
      case 'Ditugaskan':
        return belumMengumpulkan;
      case 'Dinilai':
        return sudahDinilai;
      default:
        return raw;
    }
  }
}

class PengumpulanItem {
  final int? penggunaId;
  final String studentName;
  final String email;
  final String profilePicture;
  final String? fileName;
  final List<LampiranItem> lampiran;
  final DateTime? submittedAt;
  final bool isSubmitted;
  final bool isLate;
  String status;
  int? score;

  PengumpulanItem({
    this.penggunaId,
    required this.studentName,
    this.email = '',
    this.profilePicture = '',
    this.fileName,
    List<LampiranItem>? lampiran,
    this.submittedAt,
    bool? isSubmitted,
    bool? isLate,
    required String status,
    this.score,
  }) : lampiran = lampiran ?? const [],
       status = PengumpulanStatus.normalize(status),
       isLate = isLate ?? (status == PengumpulanStatus.terlambat),
       isSubmitted =
           isSubmitted ??
           (status != 'Ditugaskan' &&
               status != PengumpulanStatus.belumMengumpulkan &&
               status != PengumpulanStatus.tidakMengumpulkan);

  String get keyId =>
      penggunaId != null && penggunaId! > 0 ? 'u_$penggunaId' : studentName;

  bool get isMarkAsDone => isSubmitted && lampiran.isEmpty && fileName == null;
}
