class MateriModel {
  final String title; // "Syntax PHP"
  final String author; // "Joko Sutoyo"
  final DateTime postedAt; // tanggal + jam diposting
  final String description; // isi keterangan materi
  final String fileName; // "Modul 03 Statement Control.pdf"
  final String fileType; // "PDF"

  const MateriModel({
    required this.title,
    required this.author,
    required this.postedAt,
    required this.description,
    required this.fileName,
    required this.fileType,
  });
}