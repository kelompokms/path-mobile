enum LampiranType { file, link }

class LampiranModel {
  final LampiranType type;
  final String name; // nama file, atau tulisan "Link"
  final String detail; // "PDF" untuk file, alamat untuk link

  const LampiranModel({
    required this.type,
    required this.name,
    required this.detail,
  });
}