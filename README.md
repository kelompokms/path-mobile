# PATH Mobile

**PATH (Personal Adaptive Teaching Hub)** adalah aplikasi mobile *AI-Driven Learning Management System (LMS)* berbasis Flutter yang mendukung proses belajar mengajar untuk peran **Siswa**, **Pengajar**, dan **Admin**.

---

## Fitur Utama

### 1. Autentikasi & Profil
- Halaman selamat datang (*Welcome*), registrasi, login, lupa kata sandi, dan dukungan OAuth.
- Manajemen profil pengguna, ubah foto profil, ubah kata sandi, dan halaman bantuan.

### 2. Beranda & Manajemen Kelas (Siswa)
- Daftar kelas terdaftar ditampilkan secara responsif dalam layout **1 kolom penuh per baris** pada halaman **Beranda** dan **Kelas**.
- Bergabung ke kelas menggunakan **kode kelas** (serta opsi membatalkan pendaftaran dari kelas).
- Halaman detail kelas dengan 3 tab utama:
  - **Materi**: daftar materi pembelajaran lengkap dengan detail konten dan lampiran.
  - **Tugas**: daftar tugas, detail instruksi, pengumpulan tugas (file/tautan), serta **bantuan AI (*AI Help Section*)**.
  - **Anggota**: daftar pengajar dan peserta kelas.

### 3. Pengajar
- Pembuatan dan pengelolaan kelas, materi, serta tugas.
- Penilaian pengumpulan tugas siswa dan fitur **Koreksi AI**.

### 4. Kalender & Agenda
- Tampilan kalender bulanan interaktif untuk memantau jadwal dan agenda kelas.
- Tambah dan kelola agenda kegiatan.

### 5. Dashboard Admin
- Panel admin khusus dengan 3 tab utama (**Home**, **Anggota**, **Kalender**).
- Pengelolaan pengguna (tambah/edit akun) dan agenda/event sekolah.

---

## Struktur Direktori

```text
path-mobile/
├── assets/
│   ├── banners/            # Banner SVG kelas
│   ├── icons/              # Ikon navigasi & aksi
│   └── images/             # Logo PATH, cover kelas, dan ilustrasi
├── lib/
│   ├── core/               # Konstanta aset, state store, tema, utilitas, dan widget bersama
│   │   ├── constants/
│   │   ├── data/           # ClassStore, TugasStore, dan data dummy pengembangan
│   │   ├── theme/
│   │   ├── utils/
│   │   └── widgets/        # PageFrame, TabNavigator, ConfirmDialog
│   ├── data/               # Model & repository per modul (admin, kalender, kelas, login, pengajar, profil, register)
│   ├── features/           # Modul fitur (admin, auth, home, kelas, main shell)
│   ├── routes/             # Konfigurasi routing & transisi halaman
│   ├── ui/                 # Layar & controller UI lengkap per modul
│   ├── utils/              # Helper HTTP, token storage, lampiran, tanggal, error API
│   ├── app.dart            # Root widget aplikasi (PathApp)
│   └── main.dart           # Entry point aplikasi
├── test/                   # Widget test & unit test
│   ├── unit/               # Unit test per modul (admin, auth, dashboard, kalender, kelas, profil, utils)
│   └── *.dart              # Integration / widget tests
├── DOKUMENTASI_PERUBAHAN.md
└── pubspec.yaml
```

---

## Prasyarat

Pastikan lingkungan pengembangan Anda memenuhi spesifikasi berikut:
- **Flutter SDK** (kompatibel dengan Dart SDK `^3.12.2`)
- **Android Studio / VS Code** dengan plugin Flutter & Dart
- Emulator Android / iOS Simulator / perangkat fisik, atau Chrome untuk target Web

---

## Cara Menjalankan Proyek

1. **Clone repository**
   ```bash
   git clone https://github.com/wavaalqudsi/path-mobile.git
   cd path-mobile
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Jalankan aplikasi**
   ```bash
   flutter run
   ```

---

## Pengujian & Analisis Kode

Jalankan analisis statis untuk memastikan tidak ada masalah lint atau sintaks:
```bash
flutter analyze
```

Jalankan seluruh rangkaian unit test dan widget test:
```bash
flutter test
```

Atau jalankan test spesifik, misalnya dashboard admin:
```bash
flutter test test/admin_dashboard_test.dart
```

---

## Catatan Pengembangan (Mode Dummy / Lokal)

Pada mode pengembangan lokal tanpa backend:
- **Login Admin**: gunakan username `admin`, `admin@smk2.sch.id`, atau `admin@path.sch.id` untuk diarahkan ke Dashboard Admin; selain itu akan masuk ke `MainShell`.
- **Kode Gabung Kelas (Dummy)**: tersedia kode uji coba `32hc3s`, `mapel2`, `mapel3`, dan `mapel4` melalui `ClassStore`.

---

## Dokumentasi Tambahan

- Riwayat perubahan teknis lengkap dapat dilihat pada [DOKUMENTASI_PERUBAHAN.md](./DOKUMENTASI_PERUBAHAN.md).
- Panduan kontribusi tersedia pada [CONTRIBUTING.md](./CONTRIBUTING.md).

---

## Lisensi

Proyek ini menggunakan lisensi yang tercantum pada berkas [LICENSE](./LICENSE).
