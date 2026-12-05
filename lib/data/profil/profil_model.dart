class ProfilModel {
  final int id;
  final String username;
  final String email;
  final String phone;
  final String profilePicture;
  final String role;
  final bool admin;
  final bool hasPassword;

  const ProfilModel({
    required this.id,
    required this.username,
    required this.email,
    required this.phone,
    required this.profilePicture,
    this.role = '',
    this.admin = false,
    this.hasPassword = true,
  });

  String get nama => username;

  factory ProfilModel.fromJson(Map<String, dynamic> json) {
    final rawRole = (json['role'] as String?)?.trim().toLowerCase() ?? '';
    final isAdmin = json['admin'] as bool? ?? (rawRole == 'admin');
    final effectiveRole = rawRole.isNotEmpty
        ? rawRole
        : (isAdmin ? 'admin' : '');
    return ProfilModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      username:
          (json['username'] as String?) ??
          (json['nama'] as String?) ??
          'Pengguna PATH',
      email: json['email'] as String? ?? '',
      phone: json['phone']?.toString() ?? '',
      profilePicture: json['profile_picture']?.toString() ?? '',
      role: effectiveRole,
      admin: isAdmin,
      hasPassword: json['has_password'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'username': username,
    'nama': username,
    'email': email,
    'phone': phone,
    'profile_picture': profilePicture,
    if (role.isNotEmpty) 'role': role,
    'admin': admin,
    if (!hasPassword) 'has_password': hasPassword,
  };

  ProfilModel copyWith({
    int? id,
    String? username,
    String? email,
    String? phone,
    String? profilePicture,
    String? role,
    bool? admin,
    bool? hasPassword,
  }) {
    return ProfilModel(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profilePicture: profilePicture ?? this.profilePicture,
      role: role ?? this.role,
      admin: admin ?? this.admin,
      hasPassword: hasPassword ?? this.hasPassword,
    );
  }
}

class UpdatePenggunaResponse {
  final String message;
  final ProfilModel data;

  const UpdatePenggunaResponse({
    required this.message,
    required this.data,
  });

  factory UpdatePenggunaResponse.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    return UpdatePenggunaResponse(
      message: json['message'] as String? ?? '',
      data: rawData is Map<String, dynamic>
          ? ProfilModel.fromJson(rawData)
          : const ProfilModel(
              id: 0,
              username: '',
              email: '',
              phone: '',
              profilePicture: '',
            ),
    );
  }
}

class UpdateEmailRequest {
  final String email;

  const UpdateEmailRequest({required this.email});

  Map<String, dynamic> toJson() => {'email': email};
}

class UpdatePhoneRequest {
  final String phone;

  const UpdatePhoneRequest({required this.phone});

  Map<String, dynamic> toJson() => {'phone': phone};
}

class ResetPasswordRequest {
  final String oldPassword;
  final String newPassword;

  const ResetPasswordRequest({
    required this.oldPassword,
    required this.newPassword,
  });

  Map<String, dynamic> toJson() => {
    'old_password': oldPassword,
    'new_password': newPassword,
  };
}

class BantuanKontenModel {
  final String kunci;
  final String judul;
  final String isi;
  final bool editable;

  const BantuanKontenModel({
    required this.kunci,
    required this.judul,
    required this.isi,
    this.editable = false,
  });

  BantuanKontenModel copyWith({String? isi}) => BantuanKontenModel(
    kunci: kunci,
    judul: judul,
    isi: isi ?? this.isi,
    editable: editable,
  );

  factory BantuanKontenModel.fromJson(Map<String, dynamic> json) {
    final kunci = json['kunci'] as String? ?? '';
    return BantuanKontenModel(
      kunci: kunci,
      judul: json['judul'] as String? ?? '',
      isi: json['isi'] as String? ?? '',
      editable:
          json['editable'] as bool? ??
          (kunci == 'panduan_ai' || kunci == 'kontak_kami'),
    );
  }
}
