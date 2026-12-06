import 'package:flutter/material.dart';

class AppButtonStyles {
  // Tombol putih berbayang berbentuk pil, sesuai desain
  static final ButtonStyle soft = ElevatedButton.styleFrom(
    backgroundColor: Colors.white,
    foregroundColor: Colors.black,
    disabledBackgroundColor: Colors.grey.shade100,
    disabledForegroundColor: Colors.black38,
    elevation: 3,
    shape: const StadiumBorder(),
    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
  );

  // Versi lebih kecil: untuk dialog dan tombol di baris judul
  static final ButtonStyle softCompact = ElevatedButton.styleFrom(
    backgroundColor: Colors.white,
    foregroundColor: Colors.black,
    disabledBackgroundColor: Colors.grey.shade100,
    disabledForegroundColor: Colors.black38,
    elevation: 3,
    shape: const StadiumBorder(),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
  );
}