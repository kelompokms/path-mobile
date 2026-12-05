# Dokumentasi Perubahan Project Flutter

## Ringkasan

Dokumentasi ini mencatat seluruh perubahan kode, aset, konfigurasi, dan pengujian pada project Flutter **PATH Mobile** (`path_mobile`) berdasarkan tujuh poin kebutuhan revisi dan pengembangan UI/UX serta fitur manajemen kelas:

1. **Perbesar Ukuran Font (Poin 1):** Menaikkan skala tipografi global (`AppTheme`) dan seluruh layar/widget sehingga tidak ada lagi teks di bawah `12sp`, dengan hierarki visual yang jelas dan tetap responsif tanpa overflow pada layar sempit (`320px`) hingga desktop (`1280px`).
2. **Perbaiki Desain Header Kelas dan Materi (Poin 2):** Merancang ulang header detail kelas (`ClassDetailHeader`), header detail materi/tugas (`MaterialDetailHeader`), kartu kode kelas (`ClassCodeCard`), serta menerapkan `NestedScrollView` dengan tab bar tersemat (`PinnedHeaderBarDelegate`) agar informasi terstruktur, modern, dan tidak bertumpuk.
3. **Perbaiki Fitur Kick Murid (Poin 3):** Menambahkan fitur mengeluarkan murid dari kelas pada tab daftar anggota kelas (`AnggotaKelasTab`) khusus untuk pengguna berwenang (Admin dan Guru/pemilik kelas), dilengkapi dialog konfirmasi, pemanggilan API `DELETE /kelas/{kode_kelas}/anggota/{pengguna_id}`, dan pembaruan daftar anggota secara otomatis.
4. **Sederhanakan Halaman Edit Profil (Poin 4):** Menghapus tombol **Bantuan** pada `EditProfilScreen` (sambil tetap mempertahankan menu **Bantuan** di `ProfilScreen`), menjaga seluruh fungsi edit profil, dan merapikan jarak/tata letak elemen.
5. **Ubah Tampilan Daftar Kelas (Poin 5):** Mengubah seluruh daftar kelas dari layout grid multi-kolom menjadi daftar vertikal satu kolom penuh (`full width`) menggunakan kartu horizontal (`ClassCard`) yang rapi pada `KelasScreen`, `PengajarScreen`, `AdminKelasScreen`, dan `DashboardScreen` (`EmbeddedClassGrid`).
6. **Tambahkan Fitur Ubah Banner Kelas dan Banner Default Acak (Poin 6):** Menambahkan 8 aset banner SVG bawaan, pengelola persistensi banner per kelas (`ClassBannerManager`), dialog pemilih banner (`showClassBannerPickerDialog`, mendukung preset bawaan maupun unggah gambar kustom) khusus Admin & Guru, integrasi endpoint backend dengan fallback, serta penetapan banner default acak tanpa pengulangan berurutan untuk kelas baru yang konsisten saat aplikasi dibuka ulang.
7. **Pindahkan Tombol Logout Admin ke Navbar (Poin 7):** Memindahkan tombol Logout Admin dari header konten halaman (`PageFrame`) ke navbar Admin (`BottomNavigationBar` pada mobile dan `NavigationRail` pada tablet/desktop di `LayoutScreen`) dengan ikon logout yang ringkas, dialog konfirmasi, penghapusan sesi autentikasi, dan pengalihan ke halaman login.

Total file yang terdokumentasi: **12 file baru (`Created`)**, **57 file dimodifikasi (`Modified`)**, dan **0 file dihapus**.

---

## Daftar File yang Diubah

### 1. `banner_crimson.svg`
- **Lokasi:** `assets/banners/banner_crimson.svg`
- **Jenis perubahan:** Created
- **Lokasi baris:** Baris 1–14
- **Komponen:** Aset SVG Banner Bawaan (`Merah Koral`)
- **Deskripsi:** Menambahkan aset vektor SVG bawaan bertema merah koral sebagai salah satu pilihan preset banner kelas dan sumber banner default acak.
- **Terkait:** Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak.

### 2. `banner_emerald.svg`
- **Lokasi:** `assets/banners/banner_emerald.svg`
- **Jenis perubahan:** Created
- **Lokasi baris:** Baris 1–15
- **Komponen:** Aset SVG Banner Bawaan (`Hijau Zamrud`)
- **Deskripsi:** Menambahkan aset vektor SVG bawaan bertema hijau zamrud untuk preset banner kelas dan pilihan banner default acak.
- **Terkait:** Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak.

### 3. `banner_indigo.svg`
- **Lokasi:** `assets/banners/banner_indigo.svg`
- **Jenis perubahan:** Created
- **Lokasi baris:** Baris 1–14
- **Komponen:** Aset SVG Banner Bawaan (`Indigo Malam`)
- **Deskripsi:** Menambahkan aset vektor SVG bawaan bertema indigo untuk preset banner kelas dan pilihan banner default acak.
- **Terkait:** Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak.

### 4. `banner_ocean.svg`
- **Lokasi:** `assets/banners/banner_ocean.svg`
- **Jenis perubahan:** Created
- **Lokasi baris:** Baris 1–19
- **Komponen:** Aset SVG Banner Bawaan (`Biru Samudra`)
- **Deskripsi:** Menambahkan aset vektor SVG bawaan bertema biru samudra untuk preset banner kelas dan pilihan banner default acak.
- **Terkait:** Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak.

### 5. `banner_slate.svg`
- **Lokasi:** `assets/banners/banner_slate.svg`
- **Jenis perubahan:** Created
- **Lokasi baris:** Baris 1–14
- **Komponen:** Aset SVG Banner Bawaan (`Biru Langit`)
- **Deskripsi:** Menambahkan aset vektor SVG bawaan bertema biru slate/langit untuk preset banner kelas dan pilihan banner default acak.
- **Terkait:** Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak.

### 6. `banner_sunset.svg`
- **Lokasi:** `assets/banners/banner_sunset.svg`
- **Jenis perubahan:** Created
- **Lokasi baris:** Baris 1–14
- **Komponen:** Aset SVG Banner Bawaan (`Senja Hangat`)
- **Deskripsi:** Menambahkan aset vektor SVG bawaan bertema senja hangat untuk preset banner kelas dan pilihan banner default acak.
- **Terkait:** Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak.

### 7. `banner_teal.svg`
- **Lokasi:** `assets/banners/banner_teal.svg`
- **Jenis perubahan:** Created
- **Lokasi baris:** Baris 1–14
- **Komponen:** Aset SVG Banner Bawaan (`Teal Segar`)
- **Deskripsi:** Menambahkan aset vektor SVG bawaan bertema teal segar untuk preset banner kelas dan pilihan banner default acak.
- **Terkait:** Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak.

### 8. `banner_violet.svg`
- **Lokasi:** `assets/banners/banner_violet.svg`
- **Jenis perubahan:** Created
- **Lokasi baris:** Baris 1–14
- **Komponen:** Aset SVG Banner Bawaan (`Ungu Lavender`)
- **Deskripsi:** Menambahkan aset vektor SVG bawaan bertema ungu lavender untuk preset banner kelas dan pilihan banner default acak.
- **Terkait:** Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak.

### 9. `class_banner_helper.dart`
- **Lokasi:** `lib/utils/class_banner_helper.dart`
- **Jenis perubahan:** Created
- **Lokasi baris:**
  - Baris 8–93 (`ClassBannerPreset`, `classBannerPresets`)
  - Baris 95–191 (`ClassBannerStore`, `SecureClassBannerStore`, `MemoryClassBannerStore`)
  - Baris 193–355 (`ClassBannerManager`)
- **Komponen:** `ClassBannerPreset`, `classBannerPresets`, `ClassBannerStore`, `SecureClassBannerStore`, `MemoryClassBannerStore`, `ClassBannerManager`
- **Deskripsi:** Menyediakan daftar 8 preset banner bawaan aplikasi, lapisan penyimpanan persisten berbasis `FlutterSecureStorage` (serta `MemoryClassBannerStore` untuk pengujian), pemilihan banner default acak yang menghindari pengulangan berurutan (`pickRandomDefaultBanner`), penetapan banner deterministik/persisten per `kode_kelas` (`resolveBannerForClass`, `assignRandomDefaultForNewClass`, `saveBannerForClass`), serta normalisasi URL gambar banner kustom.
- **Terkait:** Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak.

### 10. `class_banner_widgets.dart`
- **Lokasi:** `lib/ui/core/class_banner_widgets.dart`
- **Jenis perubahan:** Created
- **Lokasi baris:**
  - Baris 10–142 (`maxClassBannerImageBytes`, `ClassBannerView`)
  - Baris 144–162 (`showClassBannerPickerDialog`)
  - Baris 164–541 (`_ClassBannerPickerDialog`, `_ClassBannerPickerDialogState`)
- **Komponen:** `ClassBannerView`, `showClassBannerPickerDialog`, `_ClassBannerPickerDialog`, `_ClassBannerPickerDialogState`
- **Deskripsi:** Membuat widget `ClassBannerView` yang reaktif terhadap `ClassBannerManager` untuk merender aset banner SVG bawaan maupun gambar banner kustom (dengan fallback elegan saat offline/error), serta dialog `showClassBannerPickerDialog` yang responsif (judul dan aksi tersemat, grid preset 2 kolom, opsi unggah gambar kustom dengan batas 5 MB, dan pratinjau langsung).
- **Terkait:** Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak; Poin 2 – Perbaiki Desain Header Kelas dan Materi.

### 11. `class_header.dart`
- **Lokasi:** `lib/ui/core/class_header.dart`
- **Jenis perubahan:** Created
- **Lokasi baris:**
  - Baris 11–239 (`ClassDetailHeader`)
  - Baris 241–316 (`_HeaderGlassBadge`, `_HeaderIconButton`)
  - Baris 318–468 (`DetailHeaderMeta`, `MaterialDetailHeader`)
  - Baris 470–501 (`PinnedHeaderBarDelegate`)
- **Komponen:** `ClassDetailHeader`, `_HeaderGlassBadge`, `_HeaderIconButton`, `DetailHeaderMeta`, `MaterialDetailHeader`, `PinnedHeaderBarDelegate`
- **Deskripsi:** Membangun komponen header kelas terpadu dengan latar `ClassBannerView`, overlay gradien yang mudah dibaca, badge kode kelas (bisa disalin), tingkat/tahun ajaran, nama pengampu, deskripsi, serta tombol aksi cepat (ubah banner/edit/ubah pengampu). Juga menyediakan `MaterialDetailHeader` untuk header detail materi & tugas dengan hierarki kategori, judul, poin/badge, dan metadata, serta `PinnedHeaderBarDelegate` untuk menyematkan bar tab di `NestedScrollView`.
- **Terkait:** Poin 2 – Perbaiki Desain Header Kelas dan Materi; Poin 1 – Perbesar Ukuran Font; Poin 6 – Fitur Ubah Banner Kelas.

### 12. `revisi_fitur_test.dart`
- **Lokasi:** `test/revisi_fitur_test.dart`
- **Jenis perubahan:** Created
- **Lokasi baris:**
  - Baris 1–86 (`_makeJwt`, `_pumpWithScale`, setup `main`)
  - Baris 87–170 (Grup pengujian Poin 1 – tipografi & skala font)
  - Baris 172–235 (Grup pengujian Poin 2 – header kelas & materi)
  - Baris 237–460 (Grup pengujian Poin 3 – kick murid & otorisasi role)
  - Baris 462–523 (Grup pengujian Poin 4 – penyederhanaan Edit Profil)
  - Baris 525–632 (Grup pengujian Poin 5 – daftar kelas 1 kolom full-width)
  - Baris 634–770 (Grup pengujian Poin 6 – ubah banner kelas & default acak persisten)
  - Baris 772–889 (Grup pengujian Poin 7 – tombol logout admin di navbar mobile & desktop)
- **Komponen:** Suite pengujian otomatis (`11` test cases untuk Poin 1–7)
- **Deskripsi:** Menambahkan 11 pengujian unit dan widget menyeluruh yang memverifikasi seluruh kebutuhan revisi Poin 1–7, termasuk otorisasi role, persistensi banner antar-restart, layout 1 kolom, dialog konfirmasi, dan tidak adanya overflow pada berbagai ukuran layar.
- **Terkait:** Poin 1, 2, 3, 4, 5, 6, dan 7 (Verifikasi Otomatis).

### 13. `pubspec.yaml`
- **Lokasi:** `pubspec.yaml`
- **Jenis perubahan:** Modified
- **Lokasi baris:** Baris 72–79
- **Komponen:** Konfigurasi `flutter.assets`
- **Deskripsi:** Mendaftarkan 8 aset banner kelas baru (`assets/banners/banner_ocean.svg` hingga `banner_slate.svg`) agar terbundel dalam aplikasi Flutter.
- **Terkait:** Poin 6 – Banner Default Aplikasi & Fitur Ubah Banner Kelas.

### 14. `pubspec.lock`
- **Lokasi:** `pubspec.lock`
- **Jenis perubahan:** Modified
- **Lokasi baris:** Baris 8, 11, 160, 163, 168, 171, 176, 179, 192, 195, 282, 285, 300, 303, 348, 351, 356, 359, 452, 455, 548, 551, 713, 716, 721, 724, 806
- **Komponen:** Lockfile dependensi Flutter (hasil sinkronisasi `flutter pub get`)
- **Deskripsi:** Diperbarui otomatis oleh `flutter pub get` setelah pendaftaran aset pada `pubspec.yaml` (penyesuaian versi minor paket SDK/transitive sesuai Flutter SDK aktif tanpa menambah dependensi baru).
- **Terkait:** Poin 6 – Konfigurasi aset.

### 15. `main.dart`
- **Lokasi:** `lib/main.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 5 (import `class_banner_helper.dart`)
  - Baris 10–13 (`main`)
- **Komponen:** `main()`
- **Deskripsi:** Menginisialisasi `ClassBannerManager.instance.initialize()` secara paralel bersama `initializeAuth()` saat startup aplikasi sehingga pilihan banner kelas yang tersimpan langsung tersedia sejak frame pertama.
- **Terkait:** Poin 6 – Persistensi Banner Kelas saat Aplikasi Dibuka Kembali.

### 16. `admin_model.dart`
- **Lokasi:** `lib/data/admin/admin_model.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 94, 106 (properti `banner` dan konstruktor `AdminKelasModel`)
  - Baris 109–134 (`AdminKelasModel.copyWith`)
  - Baris 148–151, 160, 167–168, 179 (`AdminKelasModel.fromJson` dan `AdminKelasModel.toClassItem`)
  - Baris 193 (`AdminKelasModel.toJson`)
- **Komponen:** `AdminKelasModel` (`banner`, `copyWith`, `fromJson`, `toClassItem`, `toJson`)
- **Deskripsi:** Menambahkan dukungan field `banner` pada model kelas admin agar nilai banner dari/ke backend dan konversi ke `ClassItem` tetap terjaga per kelas.
- **Terkait:** Poin 6 – Fitur Ubah Banner Kelas & Integrasi Backend.

### 17. `admin_repository.dart`
- **Lokasi:** `lib/data/admin/admin_repository.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 172, 185–186 (`AdminRepository.createKelas`)
  - Baris 258–313 (`AdminRepository.updateBannerKelas`)
- **Komponen:** `AdminRepository.createKelas`, `AdminRepository.updateBannerKelas`
- **Deskripsi:** Menyertakan parameter opsional `banner` saat admin membuat kelas baru, serta menambahkan method `updateBannerKelas` yang memanggil `PATCH /admin/kelas/{kode}/banner` dengan fallback otomatis ke `PATCH /kelas/{kode}/banner` dan `PATCH /kelas/{kode}` jika endpoint khusus belum tersedia di server.
- **Terkait:** Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak.

### 18. `kelas_model.dart`
- **Lokasi:** `lib/data/kelas/kelas_model.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 19, 33 (properti `banner` dan konstruktor `KelasModel`)
  - Baris 38–65 (`KelasModel.copyWith`)
  - Baris 79, 83–85, 92, 99–100, 113 (`KelasModel.fromJson` dan `KelasModel.toClassItem`)
  - Baris 128 (`KelasModel.toJson`)
  - Baris 190, 197, 205 (`CreateKelasRequest`, `toJson`)
  - Baris 212, 217, 223 (`UpdateKelasRequest`, `toJson`)
- **Komponen:** `KelasModel`, `CreateKelasRequest`, `UpdateKelasRequest`
- **Deskripsi:** Menambahkan properti `banner` (parsing multi-key: `banner`, `banner_url`, `cover`) beserta dukungan serialisasi pada request pembuatan dan pembaruan kelas.
- **Terkait:** Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak.

### 19. `kelas_repository.dart`
- **Lokasi:** `lib/data/kelas/kelas_repository.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 207–227 (`KelasRepository.kickMurid`)
  - Baris 229–295 (`KelasRepository.updateBannerKelas`)
- **Komponen:** `KelasRepository.kickMurid`, `KelasRepository.updateBannerKelas`
- **Deskripsi:** Menambahkan pemanggilan endpoint `DELETE /kelas/{kode_kelas}/anggota/{pengguna_id}` untuk mengeluarkan murid secara permanen di backend, serta `PATCH /kelas/{kode_kelas}/banner` (dengan fallback `PATCH /kelas/{kode_kelas}` via `UpdateKelasRequest`) untuk menyimpan perubahan banner kelas ke backend.
- **Terkait:** Poin 3 – Perbaiki Fitur Kick Murid; Poin 6 – Fitur Ubah Banner Kelas.

### 20. `pengajar_repository.dart`
- **Lokasi:** `lib/data/pengajar/pengajar_repository.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 111–113 (`PengajarRepository.kickMurid`)
  - Baris 115–128 (`PengajarRepository.updateBannerKelas`)
- **Komponen:** `PengajarRepository.kickMurid`, `PengajarRepository.updateBannerKelas`
- **Deskripsi:** Meneruskan aksi kick murid dan pembaruan banner kelas dari layer pengajar ke `KelasRepository`.
- **Terkait:** Poin 3 – Perbaiki Fitur Kick Murid; Poin 6 – Fitur Ubah Banner Kelas.

### 21. `kelas_controller.dart`
- **Lokasi:** `lib/ui/kelas/kelas_controller.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:** Baris 67–70
- **Komponen:** `KelasController.kickMurid`
- **Deskripsi:** Menambahkan method `kickMurid(kodeKelas, penggunaId)` yang meneruskan permintaan penghapusan keanggotaan murid ke `KelasRepository`.
- **Terkait:** Poin 3 – Perbaiki Fitur Kick Murid.

### 22. `pengajar_controller.dart`
- **Lokasi:** `lib/ui/pengajar/pengajar_controller.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 12 (import `class_banner_helper.dart`)
  - Baris 98, 105, 108–110, 120, 133–141 (`PengajarController.createKelas`)
  - Baris 149, 153, 158–160 (`PengajarController.editKelas`)
  - Baris 171–199 (`PengajarController.updateBannerKelas`)
  - Baris 214–217 (`PengajarController.kickMurid`)
- **Komponen:** `PengajarController.createKelas`, `editKelas`, `updateBannerKelas`, `kickMurid`
- **Deskripsi:** Menetapkan banner default acak (atau banner pilihan) saat membuat kelas baru, mempertahankan banner saat mengedit detail kelas, menambahkan `updateBannerKelas` yang menyinkronkan state lokal terlebih dahulu sebelum menyimpan ke `ClassBannerManager` dan backend, serta menambahkan `kickMurid`.
- **Terkait:** Poin 3 – Perbaiki Fitur Kick Murid; Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak.

### 23. `admin_controller.dart`
- **Lokasi:** `lib/ui/admin/admin_controller.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 6 (import `class_banner_helper.dart`)
  - Baris 274, 276, 278–280, 289, 293–301 (`AdminController.createKelas`)
  - Baris 306, 310–320 (`AdminController.uploadKelasCsv`)
  - Baris 324–348 (`AdminController.updateBannerKelas`)
- **Komponen:** `AdminController.createKelas`, `uploadKelasCsv`, `updateBannerKelas`
- **Deskripsi:** Memberikan banner default acak tanpa pengulangan berurutan untuk kelas baru yang dibuat secara manual maupun massal via CSV (jika banner belum diisi), serta menambahkan `updateBannerKelas` yang menyimpan perubahan banner per kelas ke backend dan `ClassBannerManager`.
- **Terkait:** Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak.

### 24. `app_theme.dart`
- **Lokasi:** `lib/ui/core/app_theme.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 165–221 (`AppTheme.lightTheme` – `scaledTextTheme`)
  - Baris 240–249 (`bottomNavigationBarTheme`, `navigationRailTheme`)
  - Baris 257, 264–268 (`tabBarTheme`)
  - Baris 274–278, 280–290, 292–293, 296 (`inputDecorationTheme`)
  - Baris 304–307 (`elevatedButtonTheme`)
  - Baris 319–322 (`outlinedButtonTheme`)
  - Baris 331–334 (`textButtonTheme`)
  - Baris 343–350 (`dialogTheme`)
  - Baris 365 (`AppTheme.softButton`)
  - Baris 380, 384 (`AppTheme.softCompactButton`)
- **Komponen:** `AppTheme.lightTheme`, `AppTheme.softButton`, `AppTheme.softCompactButton`
- **Deskripsi:** Meningkatkan skala tipografi terpusat (`headlineSmall` 22sp, `titleLarge` 20sp, `titleMedium` 17sp, `titleSmall` 15.5sp, `bodyLarge` 16sp, `bodyMedium` 15sp, `bodySmall` 13.5sp, `labelLarge` 15sp, `labelMedium` 13.5sp, `labelSmall` 12.5sp) serta memperbesar ukuran font tombol, input, tab, navbar, dan dialog secara konsisten.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 25. `anggota_kelas_tab.dart`
- **Lokasi:** `lib/ui/core/anggota_kelas_tab.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 18, 30 (`AnggotaKelasTab` – parameter `onKickMurid`)
  - Baris 153–199 (`_AnggotaKelasTabState._handleKick`)
  - Baris 270 (`_AnggotaKelasTabState.build` – meneruskan `onKickMurid` khusus section Murid saat berwenang)
  - Baris 288, 300 (`_AnggotaSectionCard` – properti `onKickMurid`)
  - Baris 320, 330–331, 341–342, 348, 351, 355, 363, 369, 376, 396, 401–402, 408, 412, 419–420, 437, 454–455, 463–464, 470, 492–495, 499–500, 508–513, 515 (`_AnggotaSectionCard.build` – tipografi & layout baris anggota)
  - Baris 527–564 (`_AnggotaSectionCard.build` – menu aksi & tombol keluarkan murid dengan `Flexible` anti-overflow)
  - Baris 656–661 (`_AnggotaKelasScreenState.build` – meneruskan `onKickMurid` untuk Guru)
- **Komponen:** `AnggotaKelasTab`, `_AnggotaKelasTabState._handleKick`, `_AnggotaSectionCard`, `_AnggotaKelasScreenState`
- **Deskripsi:** Menambahkan tombol/menu **Keluarkan dari kelas** khusus bagi Admin dan Guru/pemilik kelas pada daftar Murid (tersembunyi untuk Murid biasa dan Asisten), menampilkan dialog konfirmasi sebelum mengeksekusi `onKickMurid`, lalu memuat ulang daftar anggota secara otomatis dari backend. Sekaligus menaikkan ukuran font nama, email, dan badge anggota.
- **Terkait:** Poin 3 – Perbaiki Fitur Kick Murid; Poin 1 – Perbesar Ukuran Font.

### 26. `class_card.dart`
- **Lokasi:** `lib/ui/core/class_card.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 6 (import `class_banner_widgets.dart`)
  - Baris 17, 27, 38, 48 (`ClassItem.banner`, `copyWith`), Baris 54 (penghapusan 23 baris duplikat palet warna lama)
  - Baris 61, 70 (`ClassCard` – properti `onChangeBanner`)
  - Baris 73–92 (`ClassCard._buildBanner` – render `ClassBannerView`)
  - Baris 94–157 (`ClassCard._buildMenuButton` – opsi menu **Ubah banner kelas** bersama edit/pengampu)
  - Baris 159–305 (`ClassCard._buildDetails` & `ClassCard.build` – desain kartu horizontal full-width 1 kolom yang rapi menampilkan judul, kode kelas, tingkat/tahun, pengampu, dan deskripsi dengan font lebih besar)
  - Baris 370, 379 (`EmptyClassView.build`)
  - Baris 476–477, 500, 503, 536, 544, 550 (`_JoinClassFormState.build`)
  - Baris 668–669, 673, 676–680, 695, 698–702, 711 (`_EditKelasDialogState.build`)
- **Komponen:** `ClassItem`, `ClassCard`, `EmptyClassView`, `_JoinClassFormState`, `_EditKelasDialogState`
- **Deskripsi:** Mengubah desain `ClassCard` agar optimal untuk tampilan daftar vertikal satu kolom penuh (`full width`) dengan banner kelas dinamis (`ClassBannerView`), badge kode kelas, informasi tingkat/pengampu/deskripsi yang jelas, menu **Ubah banner kelas** bagi pengguna berwenang, serta ukuran font lebih besar pada kartu, tampilan kosong, form gabung kelas, dan dialog edit kelas.
- **Terkait:** Poin 5 – Ubah Tampilan Daftar Kelas; Poin 6 – Fitur Ubah Banner Kelas; Poin 1 – Perbesar Ukuran Font.

### 27. `layout_screen.dart`
- **Lokasi:** `lib/ui/core/layout_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 184–198 (`_LayoutScreenState._confirmLogout` – dialog konfirmasi, pembersihan auth & pengalihan ke `/login`)
  - Baris 247–253, 256–257, 265–274, 282 (`_LayoutScreenState.build` – `BottomNavigationBar` dengan item **Keluar** (`Icons.logout`) untuk Admin, label & ukuran font nyaman)
  - Baris 312–313, 317–318, 328–376 (`_LayoutScreenState.build` – `NavigationRail` pada tablet/desktop dengan tombol **Keluar** di area `trailing` navbar dan skala font lebih besar)
- **Komponen:** `_LayoutScreenState._confirmLogout`, `_LayoutScreenState.build`
- **Deskripsi:** Memindahkan tombol Logout Admin ke navbar aplikasi (`BottomNavigationBar` di mobile dan `NavigationRail` di tablet/desktop) menggunakan ikon `Icons.logout`, lengkap dengan dialog konfirmasi, penghapusan sesi autentikasi, dan redirect ke `/login`, sekaligus menghilangkan pengiriman `onLogout` ke `AdminActionScope` di konten halaman.
- **Terkait:** Poin 7 – Pindahkan Tombol Logout Admin ke Navbar; Poin 1 – Perbesar Ukuran Font.

### 28. `page_frame.dart`
- **Lokasi:** `lib/ui/core/page_frame.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 7–8 (import `admin_action_scope`)
  - Baris 11, 18 (`AdminActionScope` – menghapus callback `onLogout` dari header konten)
  - Baris 47 (penghapusan 13 baris tombol logout di header `PageFrame`)
  - Baris 62, 72, 78–79, 106, 121 (`PageFrame.build` – penyesuaian ukuran teks breadcrumb dan header)
  - Baris 170–171 (`BackTitleRow.build` – judul `18sp`)
  - Baris 232, 239, 241 (`showConfirmDialog` – judul `18sp`, pesan `14sp`)
  - Baris 278, 285, 287 (`showInfoDialog` – judul `18sp`, pesan `14sp`)
- **Komponen:** `AdminActionScope`, `PageFrame`, `BackTitleRow`, `showConfirmDialog`, `showInfoDialog`
- **Deskripsi:** Menghapus tombol Logout Admin dari header konten halaman (`PageFrame`) karena telah dipindahkan ke navbar (`LayoutScreen`), serta meningkatkan ukuran font breadcrumb, judul halaman, dan dialog konfirmasi/informasi.
- **Terkait:** Poin 7 – Pindahkan Tombol Logout Admin ke Navbar; Poin 1 – Perbesar Ukuran Font.

### 29. `post_card.dart`
- **Lokasi:** `lib/ui/core/post_card.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 73, 75, 81, 120, 124, 128, 135 (`PostCard.build`)
  - Baris 247, 259 (`FileCard.build`)
  - Baris 320, 331 (`LampiranPickerButtons.build`)
  - Baris 465–469 (`_LampiranEditorState.build`)
  - Baris 566, 582 (`_AddLinkDialogState.build`)
- **Komponen:** `PostCard`, `FileCard`, `LampiranPickerButtons`, `_LampiranEditorState`, `_AddLinkDialogState`
- **Deskripsi:** Memperbesar ukuran font judul, label tipe postingan, tanggal, nama file lampiran, serta tombol dan dialog tambah link agar mudah dibaca di perangkat mobile.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 30. `file_preview_screen.dart`
- **Lokasi:** `lib/ui/core/file_preview_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:** Baris 197, 233, 267–268, 302, 311
- **Komponen:** `_FilePreviewScreenState._buildPreviewBody`
- **Deskripsi:** Meningkatkan ukuran font teks status pratinjau, pesan kesalahan, dan label aksi pada layar pratinjau lampiran.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 31. `kelas_screen.dart`
- **Lokasi:** `lib/ui/kelas/kelas_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 129 (`_KelasScreenState.build` – ukuran font tab/segmen)
  - Baris 409, 427–428, 445, 449, 451, 454, 457 (`_RegisteredClassesSectionState._buildBody`)
- **Komponen:** `_KelasScreenState`, `_RegisteredClassesSectionState._buildBody`
- **Deskripsi:** Mengubah tampilan daftar kelas terdaftar murid dari `GridView` multi-kolom menjadi `ListView.separated` satu kolom penuh (`full width`) dengan jarak antaritem yang konsisten dan tipografi yang diperbesar.
- **Terkait:** Poin 5 – Ubah Tampilan Daftar Kelas; Poin 1 – Perbesar Ukuran Font.

### 32. `class_detail_screen.dart`
- **Lokasi:** `lib/ui/kelas/class_detail_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 7 (import `class_header.dart`)
  - Baris 100–135, 138, 139 (penghapusan 8 baris header lama), 141–145, 149–168 (`_ClassDetailScreenState.build`)
  - Baris 269–270 (`_ClassDetailScreenState._buildTugasTab`)
- **Komponen:** `_ClassDetailScreenState.build`, `_ClassDetailScreenState._buildTugasTab`
- **Deskripsi:** Menerapkan `ClassDetailHeader` dalam `NestedScrollView` dengan tab Materi/Tugas/Anggota tersemat (`SliverPersistentHeader` + `PinnedHeaderBarDelegate`), memastikan murid biasa tidak menerima aksi `onKickMurid` maupun `onChangeBanner`, serta memperbesar teks pada tab tugas.
- **Terkait:** Poin 2 – Perbaiki Desain Header Kelas dan Materi; Poin 1 – Perbesar Ukuran Font; Poin 3 – Keamanan Hak Akses.

### 33. `materi_detail_screen.dart`
- **Lokasi:** `lib/ui/kelas/materi_detail_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 4 (import `class_header.dart`)
  - Baris 393–394, 399–401, 415 (`_MateriDetailScreenState._markdownStyle`)
  - Baris 436 (penghapusan 2 baris header lama), 450–469, 471–481, 506–512, 528 (`_MateriDetailScreenState.build`)
  - Baris 594–595, 603, 630–634, 650, 653, 656, 668, 673, 696, 712, 727–728, 747, 795, 820, 826 (`_MateriDetailScreenState._buildAiSection`)
- **Komponen:** `_MateriDetailScreenState._markdownStyle`, `build`, `_buildAiSection`
- **Deskripsi:** Mengganti header materi lama dengan `MaterialDetailHeader` yang terstruktur rapi (kategori Materi, judul tegas, metadata pengajar + tanggal & jam GMT+7), serta meningkatkan skala font isi materi, Markdown, dan panel asisten AI.
- **Terkait:** Poin 2 – Perbaiki Desain Header Kelas dan Materi; Poin 1 – Perbesar Ukuran Font.

### 34. `tugas_detail_screen.dart`
- **Lokasi:** `lib/ui/kelas/tugas_detail_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 3 (import `class_header.dart`)
  - Baris 276 (penghapusan 3 baris), 286, 294, 299, 322 (`_TugasDetailScreenState.build`)
  - Baris 339, 343–353, 355–357, 360, 366, 373, 382, 384–386, 391, 394–398 (`_TugasDetailScreenState._buildTaskDetails`)
  - Baris 454–455, 463–464, 484, 518, 568, 582, 594, 617 (`_TugasDetailScreenState._buildSubmissionCard`)
- **Komponen:** `_TugasDetailScreenState.build`, `_buildTaskDetails`, `_buildSubmissionCard`
- **Deskripsi:** Mengganti header detail tugas murid dengan `MaterialDetailHeader` (kategori Tugas, badge poin, metadata pengajar + waktu posting GMT+7 + tenggat), serta memperbesar font nilai, deskripsi, dan kartu pengumpulan tugas.
- **Terkait:** Poin 2 – Perbaiki Desain Header Kelas dan Materi; Poin 1 – Perbesar Ukuran Font.

### 35. `pengajar_screen.dart`
- **Lokasi:** `lib/ui/pengajar/pengajar_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:** Baris 146, 158–159, 168, 172, 174, 177, 182, 202–209
- **Komponen:** `_TeachingClassesSectionState.build`
- **Deskripsi:** Mengubah daftar kelas mengajar guru dari `GridView` menjadi `ListView.separated` vertikal satu kolom penuh (`full width`), menghubungkan callback `onChangeBanner` pada `ClassCard` khusus bagi guru (bukan asisten), dan memperbesar ukuran teks bagian daftar kelas.
- **Terkait:** Poin 5 – Ubah Tampilan Daftar Kelas; Poin 6 – Fitur Ubah Banner Kelas; Poin 1 – Perbesar Ukuran Font.

### 36. `pengajar_items.dart`
- **Lokasi:** `lib/ui/pengajar/pengajar_items.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 4, 7 (import `class_banner_widgets.dart`, `class_banner_helper.dart`)
  - Baris 61–119 (`changeKelasBannerWithDialog`)
- **Komponen:** `changeKelasBannerWithDialog`
- **Deskripsi:** Menambahkan helper `changeKelasBannerWithDialog` yang membuka dialog pemilih banner kelas, memanggil `PengajarController.updateBannerKelas`, menampilkan notifikasi `SnackBar`, dan mengembalikan `ClassItem` terbaru agar UI langsung terbarui.
- **Terkait:** Poin 6 – Fitur Ubah Banner Kelas.

### 37. `pengajar_detail_screen.dart`
- **Lokasi:** `lib/ui/pengajar/pengajar_detail_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 8 (import `class_header.dart`)
  - Baris 75–86 (`_PengajarDetailScreenState._changeBanner`)
  - Baris 363–389, 391–402, 405, 406 (penghapusan 8 baris), 408–412, 416–453 (`_PengajarDetailScreenState.build`)
  - Baris 460–561 (`_PengajarDetailScreenState._buildMateriTab`)
  - Baris 566–568, 592–685 (`_PengajarDetailScreenState._buildTugasTab`)
- **Komponen:** `_PengajarDetailScreenState._changeBanner`, `build`, `_buildMateriTab`, `_buildTugasTab`
- **Deskripsi:** Menggunakan `ClassDetailHeader` dengan aksi ubah banner & edit kelas khusus Guru di dalam `NestedScrollView` dengan tab bar tersemat (`PinnedHeaderBarDelegate`), meneruskan `onKickMurid` ke `AnggotaKelasTab` khusus untuk Guru (tidak untuk Asisten), serta menempatkan `ClassCodeCard` dan tombol tambah tugas di dalam `ListView` tab agar aman dari overflow pada layar kecil dengan font besar.
- **Terkait:** Poin 2 – Perbaiki Desain Header Kelas dan Materi; Poin 3 – Perbaiki Fitur Kick Murid; Poin 6 – Fitur Ubah Banner Kelas; Poin 1 – Perbesar Ukuran Font.

### 38. `pengajar_widgets.dart`
- **Lokasi:** `lib/ui/pengajar/pengajar_widgets.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 5 (penghapusan 1 baris import tidak terpakai)
  - Baris 9, 11–15 (`ClassCodeCard` – konstruktor)
  - Baris 29, 39–43, 51, 53, 59–62, 67, 71 (`ClassCodeCard._showBigCode`)
  - Baris 85–106, 108–111, 113–125, 128–227, 229–233 (`ClassCodeCard.build`)
  - Baris 317–318, 322, 325, 332, 340, 343, 352 (`_EditPostinganDialogState.build`)
- **Komponen:** `ClassCodeCard`, `ClassCodeCard._showBigCode`, `_EditPostinganDialogState`
- **Deskripsi:** Merancang ulang `ClassCodeCard` agar lebih rapi, sederhana, dan modern (menampilkan kode kelas dalam pill kontras, tombol salin/perbesar/bagikan tertata rapi tanpa sesak), serta memperbesar font dialog tampilan kode besar dan dialog edit postingan.
- **Terkait:** Poin 2 – Perbaiki Desain Header Kelas dan Materi; Poin 1 – Perbesar Ukuran Font.

### 39. `pengajar_materi_detail_screen.dart`
- **Lokasi:** `lib/ui/pengajar/pengajar_materi_detail_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 4 (import `class_header.dart`)
  - Baris 393–394, 399–401, 415 (`_PengajarMateriDetailScreenState._markdownStyle`)
  - Baris 454 (penghapusan 2 baris), 468–487, 490, 493–497, 527–533, 551 (`_PengajarMateriDetailScreenState.build`)
  - Baris 640–641, 649, 676–680, 696, 699, 702, 714, 719, 742, 758, 773–774, 793, 841, 866, 872 (`_PengajarMateriDetailScreenState._buildAiSection`)
- **Komponen:** `_PengajarMateriDetailScreenState._markdownStyle`, `build`, `_buildAiSection`
- **Deskripsi:** Menerapkan `MaterialDetailHeader` pada halaman detail materi pengajar dan meningkatkan ukuran font konten, Markdown, serta bagian AI pengajar.
- **Terkait:** Poin 2 – Perbaiki Desain Header Kelas dan Materi; Poin 1 – Perbesar Ukuran Font.

### 40. `pengajar_tugas_detail_screen.dart`
- **Lokasi:** `lib/ui/pengajar/pengajar_tugas_detail_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 4 (import `class_header.dart`)
  - Baris 76 (penghapusan 2 baris), 91, 118, 122–132, 134–136, 139, 144, 148–149, 160, 164, 168 (`_PengajarTugasDetailScreenState.build`)
- **Komponen:** `_PengajarTugasDetailScreenState.build`
- **Deskripsi:** Menerapkan `MaterialDetailHeader` pada halaman detail tugas pengajar (kategori Tugas, badge poin, metadata pengajar + waktu posting + tenggat) dan memperbesar teks deskripsi serta keterangan tombol penilaian.
- **Terkait:** Poin 2 – Perbaiki Desain Header Kelas dan Materi; Poin 1 – Perbesar Ukuran Font.

### 41. `buat_materi_screen.dart`
- **Lokasi:** `lib/ui/pengajar/buat_materi_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 11 (penghapusan 1 baris import tidak terpakai)
  - Baris 115, 121, 134, 148, 154, 196, 200, 228, 236 (`_BuatMateriScreenState.build`)
  - Baris 425, 431, 448, 454, 465, 496–497, 507, 543–544, 567 (`_BuatMateriAiScreenState.build`)
  - Baris 689, 697–698, 714 (`_KonfirmasiMateriAiScreenState.build`)
- **Komponen:** `_BuatMateriScreenState`, `_BuatMateriAiScreenState`, `_KonfirmasiMateriAiScreenState`
- **Deskripsi:** Memperbesar ukuran font label formulir, petunjuk, tombol, dan pratinjau pembuatan materi manual maupun berbasis AI.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 42. `tugas_form_screen.dart`
- **Lokasi:** `lib/ui/pengajar/tugas_form_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 10 (penghapusan 1 baris import tidak terpakai)
  - Baris 172–173, 183, 189, 202, 212–213, 225, 231, 251, 263–264, 274, 291 (`_TugasFormScreenState.build`)
- **Komponen:** `_TugasFormScreenState.build`
- **Deskripsi:** Memperbesar ukuran font label input, opsi tenggat, poin, dan lampiran pada form pembuatan/edit tugas.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 43. `koreksi_ai_screen.dart`
- **Lokasi:** `lib/ui/pengajar/koreksi_ai_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 251–252, 271, 279–280, 284, 287, 291, 293, 373–374, 383, 385–387, 390, 397–398, 405, 409–410, 418, 422, 440, 451, 465, 479, 485, 489, 505, 509 (`_KoreksiAiScreenState.build`)
  - Baris 659 (`_PengumpulanChecklistState.build`)
  - Baris 711, 720, 726, 746, 753, 761, 769, 773, 791, 793, 803 (`_PengumpulanChecklistState._buildGroup`)
- **Komponen:** `_KoreksiAiScreenState`, `_PengumpulanChecklistState`
- **Deskripsi:** Memperbesar ukuran font informasi status, hasil evaluasi AI, skor, catatan, dan daftar murid pada halaman koreksi AI.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 44. `pengumpulan_penilaian_screen.dart`
- **Lokasi:** `lib/ui/pengajar/pengumpulan_penilaian_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 588–589, 597, 612 (`_PengumpulanPenilaianScreenState._buildSummaryCard`)
  - Baris 658, 674, 720, 735–736, 747, 749, 759–760, 771, 773, 784 (`_PengumpulanPenilaianScreenState._runAiAssessmentCheck`)
  - Baris 820–821, 831 (`_PengumpulanPenilaianScreenState._buildCounterRow`)
  - Baris 883, 935, 980, 996, 1002 (`_PengumpulanPenilaianScreenState._buildControls`)
  - Baris 1043–1044, 1056, 1066–1067, 1075, 1081 (`_PengumpulanPenilaianScreenState._buildStatusCard`)
  - Baris 1137, 1153, 1164, 1183, 1197, 1208, 1216, 1225–1226, 1235, 1245, 1279–1280, 1290, 1296, 1314, 1328 (`_PengumpulanPenilaianScreenState._buildStudentSubmissionRow`)
- **Komponen:** `_PengumpulanPenilaianScreenState` (`_buildSummaryCard`, `_runAiAssessmentCheck`, `_buildCounterRow`, `_buildControls`, `_buildStatusCard`, `_buildStudentSubmissionRow`)
- **Deskripsi:** Meningkatkan keterbacaan seluruh teks ringkasan tugas, filter, badge status, daftar pengumpulan murid, input nilai, dan dialog hasil pengecekan AI.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 45. `admin_kelas_screen.dart`
- **Lokasi:** `lib/ui/admin/admin_kelas_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 13 (import `class_banner_widgets.dart`)
  - Baris 156 (`_AdminKelasScreenState._openCreateKelasDialog` – meneruskan `banner` pilihan ke `controller.createKelas`)
  - Baris 228–229, 240, 246, 254, 264, 267, 288, 291 (`_AdminKelasScreenState._openUploadCsvDialog` – skala font dialog CSV)
  - Baris 384–423 (`_AdminKelasScreenState._openChangeBannerDialog` – dialog ubah banner per kelas untuk Admin)
  - Baris 433 (`_AdminKelasScreenState._openClassDetail` – meneruskan `onChangeBanner` ke `AdminKelasDetailScreen`)
  - Baris 485, 506–507, 686, 737, 741, 743, 746–747, 752, 760–764 (`_AdminKelasScreenState.build` – daftar kelas 1 kolom `ListView.separated`, aksi `onChangeBanner` pada `ClassCard`, dan font filter/judul lebih besar)
- **Komponen:** `_AdminKelasScreenState` (`_openCreateKelasDialog`, `_openUploadCsvDialog`, `_openChangeBannerDialog`, `_openClassDetail`, `build`)
- **Deskripsi:** Mengubah tampilan daftar kelas admin menjadi daftar vertikal satu kolom penuh (`full width`), menambahkan aksi **Ubah banner kelas** pada kartu dan detail kelas, mendukung pemilihan banner saat membuat kelas baru, dan memperbesar ukuran font antarmuka admin kelas.
- **Terkait:** Poin 5 – Ubah Tampilan Daftar Kelas; Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak; Poin 1 – Perbesar Ukuran Font.

### 46. `admin_kelas_dialogs.dart`
- **Lokasi:** `lib/ui/admin/admin_kelas_dialogs.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 5 (import `class_banner_helper.dart`)
  - Baris 13, 21 (`CreateKelasDialogResult` – field opsional `banner`)
  - Baris 42, 70 (`_AdminCreateKelasDialogState` – state `_selectedBanner` dan pengiriman saat submit)
  - Baris 102–103, 223–271, 275 (`_AdminCreateKelasDialogState.build` – pemilih opsional banner kelas dengan opsi **Acak Otomatis** atau preset bawaan, serta font lebih besar)
  - Baris 356–357, 365, 403, 426 (`_PilihPengampuDialogState.build` – skala font dialog pilih pengampu)
- **Komponen:** `CreateKelasDialogResult`, `_AdminCreateKelasDialogState`, `_PilihPengampuDialogState`
- **Deskripsi:** Menambahkan pilihan opsional banner pada dialog buat kelas baru (default kosong = **Acak Otomatis** oleh aplikasi), serta menaikkan ukuran font pada dialog pembuatan kelas dan pemilihan pengampu.
- **Terkait:** Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak; Poin 1 – Perbesar Ukuran Font.

### 47. `admin_kelas_detail_screen.dart`
- **Lokasi:** `lib/ui/admin/admin_kelas_detail_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 7, 10 (import `class_header.dart`, `responsive.dart`)
  - Baris 17–18, 25 (`AdminKelasDetailScreen` – parameter `onChangeBanner`)
  - Baris 91–99 (`_AdminKelasDetailScreenState._editBanner`)
  - Baris 104–114, 116–118, 120–131, 133, 136–163, 164 (penghapusan 19 baris header lama), 166–168, 172, 177–178, 186–191, 193–195 (`_AdminKelasDetailScreenState.build`)
  - Baris 199, 256–261, 263 (`_AdminKelasDetailScreenState._buildPostsTab`)
  - Baris 312–340, 342–368, 370–371 (`AdminPostDetailScreen.build`)
- **Komponen:** `AdminKelasDetailScreen`, `_AdminKelasDetailScreenState`, `AdminPostDetailScreen`
- **Deskripsi:** Menerapkan `ClassDetailHeader` dengan tombol ubah banner & ubah pengampu dalam `NestedScrollView` dengan tab Materi/Tugas/Anggota tersemat (`PinnedHeaderBarDelegate`), mengaktifkan fitur kick murid (`onKickMurid`) bagi Admin pada `AnggotaKelasTab`, serta mengganti header `AdminPostDetailScreen` dengan `MaterialDetailHeader`.
- **Terkait:** Poin 2 – Perbaiki Desain Header Kelas dan Materi; Poin 3 – Perbaiki Fitur Kick Murid; Poin 6 – Fitur Ubah Banner Kelas; Poin 1 – Perbesar Ukuran Font.

### 48. `admin_dashboard_screen.dart`
- **Lokasi:** `lib/ui/admin/admin_dashboard_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:** Baris 255–256, 300–301, 313, 321, 336, 418
- **Komponen:** `_AdminDashboardScreenState.build`
- **Deskripsi:** Meningkatkan ukuran font judul bagian, keterangan, label ringkasan, dan daftar statistik pada beranda admin.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 49. `admin_dashboard_widgets.dart`
- **Lokasi:** `lib/ui/admin/admin_dashboard_widgets.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 74, 86–87 (`StatSummaryCard.build`)
  - Baris 106, 114 (`PillBadge.build`)
  - Baris 151, 156, 162 (`RoleFilterChip.build`)
  - Baris 214, 219, 223 (`AiUsageRow.build`)
- **Komponen:** `StatSummaryCard`, `PillBadge`, `RoleFilterChip`, `AiUsageRow`
- **Deskripsi:** Memperbesar ukuran font angka metrik, label kartu statistik, badge, chip filter, dan baris penggunaan AI pada dasbor admin.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 50. `admin_users_screen.dart`
- **Lokasi:** `lib/ui/admin/admin_users_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:** Baris 217–218
- **Komponen:** `_AdminUsersScreenState.build`
- **Deskripsi:** Memperbesar ukuran font judul halaman **Daftar Guru dan Murid** (`20sp`, `FontWeight.w700`).
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 51. `admin_users_widgets.dart`
- **Lokasi:** `lib/ui/admin/admin_users_widgets.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 28–29, 35, 43 (`AdminUserSectionHeader.build`)
  - Baris 66 (`AdminEmptySectionNotice.build`)
  - Baris 141, 148–149, 158, 167, 171, 179, 217–222, 239–244 (`AdminUserCard.build` – termasuk `Flexible` pada item `PopupMenuItem` agar tidak overflow dengan font besar)
  - Baris 337 (`_AdminCreateUserDialogState.build`)
- **Komponen:** `AdminUserSectionHeader`, `AdminEmptySectionNotice`, `AdminUserCard`, `_AdminCreateUserDialogState`
- **Deskripsi:** Memperbesar ukuran font header seksi, nama pengguna, email, daftar kelas, menu aksi, dan dialog tambah pengguna, serta membungkus teks `PopupMenuItem` dengan `Flexible` untuk mencegah overflow.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 52. `dashboard_screen.dart`
- **Lokasi:** `lib/ui/dashboard/dashboard_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 346 (`_DashboardScreenState._buildGuruDashboard`)
  - Baris 469, 489 (`_DashboardScreenState._buildMuridDashboard`)
- **Komponen:** `_DashboardScreenState._buildGuruDashboard`, `_DashboardScreenState._buildMuridDashboard`
- **Deskripsi:** Menyesuaikan panggilan daftar kelas tersemat pada beranda guru dan murid agar menggunakan daftar vertikal satu kolom penuh (`EmbeddedClassGrid` versi 1 kolom).
- **Terkait:** Poin 5 – Ubah Tampilan Daftar Kelas; Poin 1 – Perbesar Ukuran Font.

### 53. `dashboard_widgets.dart`
- **Lokasi:** `lib/ui/dashboard/dashboard_widgets.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 1–5 (penghapusan import grid/responsive yang tidak lagi diperlukan)
  - Baris 32–33, 43 (`RoleHeader.build`)
  - Baris 133, 141–142, 153, 164 (`DashboardStatCard.build`)
  - Baris 199–200 (`SectionHeaderRow.build`)
  - Baris 260, 274, 279, 285, 315–316, 334, 344 (`SummaryListCard.build`, `_buildBadge`)
  - Baris 416, 421, 432 (`AgendaPreviewBlock.build`)
  - Baris 452, 459, 464, 466 (penghapusan 5 baris `GridView`), 468, 471 (`EmbeddedClassGrid.build` – diubah menjadi `ListView.separated` 1 kolom penuh)
  - Baris 490 (`EmptyNoticeBox.build`)
- **Komponen:** `RoleHeader`, `DashboardStatCard`, `SectionHeaderRow`, `SummaryListCard`, `AgendaPreviewBlock`, `EmbeddedClassGrid`, `EmptyNoticeBox`
- **Deskripsi:** Mengubah `EmbeddedClassGrid` dari `GridView` dua kolom menjadi `ListView.separated` satu kolom penuh agar konsisten di seluruh aplikasi, serta memperbesar ukuran font seluruh komponen dasbor.
- **Terkait:** Poin 5 – Ubah Tampilan Daftar Kelas; Poin 1 – Perbesar Ukuran Font.

### 54. `guru_stats_widgets.dart`
- **Lokasi:** `lib/ui/dashboard/guru_stats_widgets.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 132 (`_StatsTabPill.build`)
  - Baris 171–172, 179, 191 (`ClassParticipationChartCard.build`)
  - Baris 250, 258, 275, 281 (`_ClassProgressRow.build`)
  - Baris 327–328, 335, 348, 365, 406, 427 (`SubmissionActivityChartCard.build`)
  - Baris 502 (`_CompositionLegend.build`)
- **Komponen:** `_StatsTabPill`, `ClassParticipationChartCard`, `_ClassProgressRow`, `SubmissionActivityChartCard`, `_CompositionLegend`
- **Deskripsi:** Meningkatkan ukuran font judul grafik, persentase partisipasi, legenda, dan label sumbu pada kartu statistik guru.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 55. `kalender_screen.dart`
- **Lokasi:** `lib/ui/kalender/kalender_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 248–249, 260, 266, 274, 284, 287, 308, 311 (`_KalenderScreenState._openUploadKalenderCsvDialog`)
  - Baris 430–431 (`_KalenderScreenState._buildCalendarHeader`)
  - Baris 480–481, 495, 500, 504, 512 (`_KalenderScreenState._showDayAgendaDialog`)
  - Baris 643–644, 683–684 (`_KalenderScreenState.build`)
- **Komponen:** `_KalenderScreenState` (`_openUploadKalenderCsvDialog`, `_buildCalendarHeader`, `_showDayAgendaDialog`, `build`)
- **Deskripsi:** Memperbesar ukuran font header bulan kalender, dialog agenda harian, dialog unggah CSV kalender, dan judul seksi agenda.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 56. `agenda_widgets.dart`
- **Lokasi:** `lib/ui/kalender/agenda_widgets.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 38–39, 63, 71–72 (`AgendaRow.build`)
  - Baris 167–168, 180, 188 (`AgendaCard._showDetail`)
  - Baris 257–258, 265, 326, 332, 338 (`AgendaCard.build`)
- **Komponen:** `AgendaRow`, `AgendaCard`
- **Deskripsi:** Memperbesar ukuran font nama agenda, tanggal, kategori, deskripsi, dan dialog detail agenda.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 57. `month_calendar.dart`
- **Lokasi:** `lib/ui/kalender/month_calendar.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 51–53, 73–74, 95 (`MonthCalendar.build`)
  - Baris 329 (`MonthCalendar._buildCell`)
  - Baris 430 (`CalendarLegendItem.build`)
- **Komponen:** `MonthCalendar`, `CalendarLegendItem`
- **Deskripsi:** Memperbesar ukuran font nama hari, angka tanggal pada sel kalender, serta teks legenda kalender.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 58. `tambah_agenda_dialog.dart`
- **Lokasi:** `lib/ui/kalender/tambah_agenda_dialog.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 137–138, 145–149, 169–173 (`_TambahAgendaDialogState.build`)
  - Baris 294 (`DatePickerField.build`)
- **Komponen:** `_TambahAgendaDialogState`, `DatePickerField`
- **Deskripsi:** Memperbesar ukuran font judul dialog, label input, dan field pemilih tanggal pada dialog tambah agenda.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 59. `edit_profil_screen.dart`
- **Lokasi:** `lib/ui/profil/edit_profil_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 272, 274, 280, 286, 291–292, 307, 312, 315, 327–328, 331, 334, 338, 353, 391, 398–399, 405–408, 412–413 (`_EditProfilScreenState.build` – menyederhanakan `ProfilHeader` tanpa tombol Bantuan, menata ulang jarak/spasi bawah, dan memperbesar ukuran font)
  - Baris 448–449, 453–454, 462, 478, 484 (`_EditProfilScreenState._buildField` – memperbesar label, isi field, dan pesan bantuan)
- **Komponen:** `_EditProfilScreenState.build`, `_EditProfilScreenState._buildField`
- **Deskripsi:** Menghapus tombol **Bantuan** dari halaman Edit Profil (dengan tidak meneruskan `onBantuan` ke `ProfilHeader`), mempertahankan seluruh fungsi ubah foto profil, edit nama/nomor HP, dan ganti password, merapikan jarak elemen agar tidak menyisakan ruang kosong, serta menaikkan ukuran font.
- **Terkait:** Poin 4 – Sederhanakan Halaman Edit Profil; Poin 1 – Perbesar Ukuran Font.

### 60. `profil_widgets.dart`
- **Lokasi:** `lib/ui/profil/profil_widgets.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 12, 14, 21, 23 (`ProfilHeader` – menjadikan `onBantuan` opsional/nullable `VoidCallback?`)
  - Baris 46, 51–52, 63–65, 68–92, 110, 112, 115–117, 125, 138, 140, 143–145, 150–153 (`ProfilHeader.build` – merender tombol **Bantuan** secara kondisional hanya bila `onBantuan != null` tanpa menyisakan celah kosong, serta menaikkan ukuran font nama & tombol)
  - Baris 183–184, 188–189, 198–201 (`ProfilInfoRow.build` – memperbesar label dan nilai baris info profil)
- **Komponen:** `ProfilHeader`, `ProfilInfoRow`
- **Deskripsi:** Mendukung penyembunyian tombol **Bantuan** secara bersih pada `EditProfilScreen` sementara tetap menampilkannya pada `ProfilScreen`, tanpa ruang kosong tersisa, serta memperbesar ukuran font profil.
- **Terkait:** Poin 4 – Sederhanakan Halaman Edit Profil; Poin 1 – Perbesar Ukuran Font.

### 61. `profil_screen.dart`
- **Lokasi:** `lib/ui/profil/profil_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:** Baris 159, 210, 212, 220–221, 244, 246, 254–255
- **Komponen:** `_ProfilScreenState.build`
- **Deskripsi:** Memperbesar ukuran font tombol aksi dan label informasi pada halaman Profil (menu **Bantuan** tetap tersedia di sini).
- **Terkait:** Poin 1 – Perbesar Ukuran Font; Poin 4 – Konsistensi halaman Profil.

### 62. `ganti_password_screen.dart`
- **Lokasi:** `lib/ui/profil/ganti_password_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:** Baris 93–94, 105, 107, 115, 129, 135, 150, 164, 170, 181, 187, 194
- **Komponen:** `_GantiPasswordScreenState.build`
- **Deskripsi:** Memperbesar ukuran font label, hint, validasi, dan tombol simpan pada halaman Ganti Password.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 63. `bantuan_screen.dart`
- **Lokasi:** `lib/ui/profil/bantuan_screen.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 150, 156–157, 167, 169, 174, 182, 185 (`_BantuanScreenState.build`)
  - Baris 252–253 (`_EditBantuanDialogState.build`)
- **Komponen:** `_BantuanScreenState`, `_EditBantuanDialogState`
- **Deskripsi:** Memperbesar ukuran font judul, keterangan, isi panduan bantuan, dan dialog edit bantuan.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 64. `profile_photo_crop_dialog.dart`
- **Lokasi:** `lib/ui/profil/profile_photo_crop_dialog.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:** Baris 164–165, 176
- **Komponen:** `_ProfilePhotoCropDialogState.build`
- **Deskripsi:** Memperbesar ukuran font judul dan instruksi dialog crop foto profil.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 65. `oauth_buttons.dart`
- **Lokasi:** `lib/ui/auth/oauth_buttons.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:** Baris 45
- **Komponen:** `OAuthButtons.build`
- **Deskripsi:** Memperbesar ukuran font teks pemisah/label tombol masuk OAuth (`13.5sp`).
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

### 66. `admin_flows_test.dart`
- **Lokasi:** `test/admin_flows_test.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:**
  - Baris 400–401, 418, 421–429, 435, 457, 462–468 (`Admin shell, navbar navigation & logout, and role isolation` – verifikasi tombol logout Admin berada di navbar mobile & desktop dan tidak lagi di `PageFrame`)
  - Baris 521, 529 (`AdminUsersScreen` – memastikan scroll ke elemen dalam viewport dengan skala font lebih besar)
  - Baris 637–641 (`AdminKelasScreen` – verifikasi filter dan detail kelas pada daftar 1 kolom)
  - Baris 867–874 (`AdminUsersScreen` – menargetkan `Scrollable` milik `ListView` saat scroll mencari user baru)
  - Baris 1012 (penghapusan 1 baris), 1014–1019 (`AdminKelasScreen` – scroll ke item `X AKL 1` pada daftar 1 kolom di layar `320x640`)
- **Komponen:** Suite pengujian alur Admin (`admin_flows_test.dart`)
- **Deskripsi:** Menyesuaikan ekspektasi pengujian alur admin agar mencerminkan pemindahan tombol Logout Admin ke navbar (Poin 7), tata letak daftar kelas 1 kolom (Poin 5), serta skala font yang lebih besar (Poin 1).
- **Terkait:** Poin 7 – Tombol Logout Admin di Navbar; Poin 5 – Daftar Kelas 1 Kolom; Poin 1 – Perbesar Ukuran Font.

### 67. `responsive_screens_test.dart`
- **Lokasi:** `test/responsive_screens_test.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:** Baris 536–537, 569, 574, 578–579, 582–583, 586–587
- **Komponen:** Suite pengujian responsif `PengajarScreen` & `ProfilScreen`
- **Deskripsi:** Menyesuaikan navigasi pengujian pada layar responsif (menggunakan tombol **Bantuan** di `ProfilScreen` setelah dihapus dari `EditProfilScreen`, serta interaksi tab pada `NestedScrollView`).
- **Terkait:** Poin 4 – Sederhanakan Halaman Edit Profil; Poin 2 – Header Kelas; Poin 1 – Responsivitas Font.

### 68. `role_and_members_test.dart`
- **Lokasi:** `test/role_and_members_test.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:** Baris 654–657, 661–665
- **Komponen:** Suite pengujian role & anggota kelas
- **Deskripsi:** Menyesuaikan interaksi pencarian elemen pada tab anggota kelas setelah penyesuaian layout dan penambahan menu aksi anggota.
- **Terkait:** Poin 3 – Perbaiki Fitur Kick Murid; Poin 1 – Perbesar Ukuran Font.

### 69. `list_pengumpulan_test.dart`
- **Lokasi:** `test/list_pengumpulan_test.dart`
- **Jenis perubahan:** Modified
- **Lokasi baris:** Baris 449–453
- **Komponen:** Pengujian pemulihan error `PengumpulanPenilaianScreen`
- **Deskripsi:** Menambahkan `scrollUntilVisible` ke nama murid setelah retry karena ukuran font ringkasan dan kontrol yang lebih besar menempatkan daftar murid sedikit lebih ke bawah pada viewport `800x600`.
- **Terkait:** Poin 1 – Perbesar Ukuran Font.

---

## Ringkasan Perubahan Berdasarkan Fitur

### Poin 1 – Perbesar Ukuran Font
- **Tema global:** `lib/ui/core/app_theme.dart`
- **Komponen inti:** `lib/ui/core/page_frame.dart`, `lib/ui/core/layout_screen.dart`, `lib/ui/core/class_card.dart`, `lib/ui/core/class_header.dart`, `lib/ui/core/post_card.dart`, `lib/ui/core/anggota_kelas_tab.dart`, `lib/ui/core/file_preview_screen.dart`, `lib/ui/auth/oauth_buttons.dart`
- **Layar Kelas & Pengajar:** `lib/ui/kelas/kelas_screen.dart`, `lib/ui/kelas/class_detail_screen.dart`, `lib/ui/kelas/materi_detail_screen.dart`, `lib/ui/kelas/tugas_detail_screen.dart`, `lib/ui/pengajar/pengajar_screen.dart`, `lib/ui/pengajar/pengajar_detail_screen.dart`, `lib/ui/pengajar/pengajar_widgets.dart`, `lib/ui/pengajar/pengajar_materi_detail_screen.dart`, `lib/ui/pengajar/pengajar_tugas_detail_screen.dart`, `lib/ui/pengajar/buat_materi_screen.dart`, `lib/ui/pengajar/tugas_form_screen.dart`, `lib/ui/pengajar/koreksi_ai_screen.dart`, `lib/ui/pengajar/pengumpulan_penilaian_screen.dart`
- **Layar Admin, Dashboard, Kalender, & Profil:** `lib/ui/admin/admin_dashboard_screen.dart`, `lib/ui/admin/admin_dashboard_widgets.dart`, `lib/ui/admin/admin_kelas_screen.dart`, `lib/ui/admin/admin_kelas_dialogs.dart`, `lib/ui/admin/admin_kelas_detail_screen.dart`, `lib/ui/admin/admin_users_screen.dart`, `lib/ui/admin/admin_users_widgets.dart`, `lib/ui/dashboard/dashboard_screen.dart`, `lib/ui/dashboard/dashboard_widgets.dart`, `lib/ui/dashboard/guru_stats_widgets.dart`, `lib/ui/kalender/kalender_screen.dart`, `lib/ui/kalender/agenda_widgets.dart`, `lib/ui/kalender/month_calendar.dart`, `lib/ui/kalender/tambah_agenda_dialog.dart`, `lib/ui/profil/edit_profil_screen.dart`, `lib/ui/profil/profil_screen.dart`, `lib/ui/profil/profil_widgets.dart`, `lib/ui/profil/ganti_password_screen.dart`, `lib/ui/profil/bantuan_screen.dart`, `lib/ui/profil/profile_photo_crop_dialog.dart`
- **Pengujian:** `test/revisi_fitur_test.dart`, `test/list_pengumpulan_test.dart`, `test/admin_flows_test.dart`, `test/responsive_screens_test.dart`

### Poin 2 – Perbaiki Desain Header Kelas dan Materi
- **Komponen baru:** `lib/ui/core/class_header.dart` (`ClassDetailHeader`, `MaterialDetailHeader`, `DetailHeaderMeta`, `PinnedHeaderBarDelegate`)
- **Header Kelas & Materi yang diperbarui:** `lib/ui/kelas/class_detail_screen.dart`, `lib/ui/kelas/materi_detail_screen.dart`, `lib/ui/kelas/tugas_detail_screen.dart`, `lib/ui/pengajar/pengajar_detail_screen.dart`, `lib/ui/pengajar/pengajar_widgets.dart` (`ClassCodeCard`), `lib/ui/pengajar/pengajar_materi_detail_screen.dart`, `lib/ui/pengajar/pengajar_tugas_detail_screen.dart`, `lib/ui/admin/admin_kelas_detail_screen.dart` (`AdminKelasDetailScreen` & `AdminPostDetailScreen`)
- **Pengujian:** `test/revisi_fitur_test.dart`, `test/responsive_screens_test.dart`

### Poin 3 – Perbaiki Fitur Kick Murid
- **Data & API:** `lib/data/kelas/kelas_repository.dart` (`kickMurid`), `lib/data/pengajar/pengajar_repository.dart` (`kickMurid`)
- **Controller:** `lib/ui/kelas/kelas_controller.dart`, `lib/ui/pengajar/pengajar_controller.dart`
- **UI & Otorisasi Role:** `lib/ui/core/anggota_kelas_tab.dart`, `lib/ui/pengajar/pengajar_detail_screen.dart`, `lib/ui/admin/admin_kelas_detail_screen.dart`, `lib/ui/kelas/class_detail_screen.dart`
- **Pengujian:** `test/revisi_fitur_test.dart`, `test/role_and_members_test.dart`

### Poin 4 – Sederhanakan Halaman Edit Profil
- **UI Profil:** `lib/ui/profil/edit_profil_screen.dart`, `lib/ui/profil/profil_widgets.dart`, `lib/ui/profil/profil_screen.dart`
- **Pengujian:** `test/revisi_fitur_test.dart`, `test/responsive_screens_test.dart`

### Poin 5 – Ubah Tampilan Daftar Kelas (1 Kolom Penuh)
- **Kartu & Daftar Kelas:** `lib/ui/core/class_card.dart`, `lib/ui/kelas/kelas_screen.dart`, `lib/ui/pengajar/pengajar_screen.dart`, `lib/ui/admin/admin_kelas_screen.dart`, `lib/ui/dashboard/dashboard_widgets.dart` (`EmbeddedClassGrid`), `lib/ui/dashboard/dashboard_screen.dart`
- **Pengujian:** `test/revisi_fitur_test.dart`, `test/admin_flows_test.dart`

### Poin 6 – Fitur Ubah Banner Kelas & Banner Default Acak
- **Aset & Konfigurasi:** `assets/banners/banner_ocean.svg`, `banner_emerald.svg`, `banner_sunset.svg`, `banner_indigo.svg`, `banner_teal.svg`, `banner_crimson.svg`, `banner_violet.svg`, `banner_slate.svg`, `pubspec.yaml`, `pubspec.lock`, `lib/main.dart`
- **Helper & Widget Banner:** `lib/utils/class_banner_helper.dart`, `lib/ui/core/class_banner_widgets.dart`, `lib/ui/core/class_header.dart`, `lib/ui/core/class_card.dart`
- **Model, Repository & Controller:** `lib/data/kelas/kelas_model.dart`, `lib/data/kelas/kelas_repository.dart`, `lib/data/pengajar/pengajar_repository.dart`, `lib/data/admin/admin_model.dart`, `lib/data/admin/admin_repository.dart`, `lib/ui/pengajar/pengajar_controller.dart`, `lib/ui/admin/admin_controller.dart`
- **UI Pengajar & Admin:** `lib/ui/pengajar/pengajar_items.dart`, `lib/ui/pengajar/pengajar_screen.dart`, `lib/ui/pengajar/pengajar_detail_screen.dart`, `lib/ui/admin/admin_kelas_screen.dart`, `lib/ui/admin/admin_kelas_dialogs.dart`, `lib/ui/admin/admin_kelas_detail_screen.dart`
- **Pengujian:** `test/revisi_fitur_test.dart`

### Poin 7 – Pindahkan Tombol Logout Admin ke Navbar
- **Navigasi & Shell:** `lib/ui/core/layout_screen.dart`, `lib/ui/core/page_frame.dart`
- **Pengujian:** `test/revisi_fitur_test.dart`, `test/admin_flows_test.dart`

---

## Catatan Implementasi

1. **Integrasi Backend & Fallback:**
   - **Kick Murid (Poin 3):** Menggunakan `DELETE /kelas/{kode_kelas}/anggota/{pengguna_id}` (menerima status `200` atau `204`). Setelah berhasil, daftar anggota dimuat ulang secara otomatis dari backend agar tampilan selalu sinkron dengan database.
   - **Ubah Banner Kelas (Poin 6):**
     - Pengajar memanggil `PATCH /kelas/{kode_kelas}/banner` dengan payload `{"banner": "<asset_atau_url>"}` dan secara otomatis melakukan fallback ke `PATCH /kelas/{kode_kelas}` (`UpdateKelasRequest` dengan field `banner`) bila server mengembalikan `404`/`405`.
     - Admin memanggil `PATCH /admin/kelas/{kode_kelas}/banner`, lalu fallback ke `PATCH /kelas/{kode_kelas}/banner` dan `PATCH /kelas/{kode_kelas}` bila diperlukan.
     - Pembuatan kelas baru menyertakan field `banner` (berisi aset default acak jika tidak dipilih secara eksplisit) pada payload `POST /admin/kelas` maupun `POST /kelas`.
2. **Persistensi & Pengacakan Banner Default:**
   - `ClassBannerManager` menyimpan pemetaan `kode_kelas -> banner` serta jejak banner default terakhir pada `FlutterSecureStorage` (`SecureClassBannerStore`) dan diinisialisasi di `lib/main.dart`.
   - Saat kelas baru dibuat tanpa banner eksplisit, `pickRandomDefaultBanner` memilih aset acak dari 8 banner bawaan yang berbeda dari pilihan kelas baru sebelumnya sehingga tidak berurutan sama, lalu mengunci nilai tersebut per `kode_kelas` agar konsisten saat halaman dibuka ulang atau aplikasi dijalankan kembali.
   - Urutan sinkronisasi di controller (`PengajarController.updateBannerKelas` dan `AdminController.updateBannerKelas`) memperbarui state model lokal sebelum memanggil `ClassBannerManager.instance.saveBannerForClass(...)` agar listener UI langsung membaca nilai banner baru.
3. **Keamanan & Hak Akses:**
   - Aksi **Keluarkan dari kelas** hanya diberikan kepada **Admin** (`AdminKelasDetailScreen`) dan **Guru/pemilik kelas** (`PengajarDetailScreen` saat `isGuru == true`), dan disembunyikan sepenuhnya untuk **Murid biasa** (`ClassDetailScreen`) serta **Asisten**.
   - Aksi **Ubah banner kelas** hanya diaktifkan bagi **Admin** dan **Guru/pemilik kelas**, tidak pernah muncul untuk Murid maupun Asisten.
4. **Responsivitas & Tata Letak:**
   - Seluruh halaman detail kelas menggunakan `NestedScrollView` dengan `ClassDetailHeader` di `SliverToBoxAdapter` dan bar tab/chip tersemat via `SliverPersistentHeader(pinned: true, delegate: PinnedHeaderBarDelegate(...))` sehingga bebas overflow bahkan pada viewport ekstrem (`320x480` pada `textScaleFactor 1.6x` dan `768x260` landscape pendek).
   - Pemindaian otomatis terhadap seluruh `lib/ui/**/*.dart` memastikan **0** deklarasi `fontSize < 12`.
5. **File Registrant Platform:**
   - Menjalankan `flutter pub get` menyentuh penanda akhiran baris (CRLF/LF) pada file generated registrant (`linux/flutter/*`, `macos/Flutter/*`, `windows/flutter/*`) dengan **0 baris perubahan isi** (`git diff --stat` kosong). Tidak ada perubahan logika pada kode native platform.

---

## Status Pengujian

Pengujian dilakukan menggunakan `flutter analyze` dan `flutter test` setelah seluruh implementasi selesai:

| Pemeriksaan | Hasil | Detail |
| --- | --- | --- |
| **Pemindaian Ukuran Font (`< 12sp` di `lib/ui/`)** | **Lulus (0 temuan)** | Tidak ada lagi `fontSize` di bawah `12sp` pada seluruh file UI. |
| **`flutter analyze`** | **0 error, 0 warning** | Tidak ada error, warning, ataupun lint info baru pada file yang dibuat/dimodifikasi (hanya info deprecasi bawaan Flutter 3.47 `package:flutter/material.dart` dan 2 info pra-revisi pada file yang tidak diubah). |
| **`test/revisi_fitur_test.dart` (Suite Baru Poin 1–7)** | **11 / 11 Lulus** | Mencakup seluruh Poin 1–7: skala tipografi & bebas overflow (`1.6x`), header kelas & materi, kick murid + otorisasi Admin/Guru vs Murid, penyederhanaan Edit Profil, daftar kelas 1 kolom full-width, ubah banner kelas + default acak persisten, serta logout admin di navbar mobile & desktop. |
| **Suite Pengujian Regresi (`flutter test`)** | **175 Lulus, 3 Gagal (pra-revisi)** | Seluruh suite `admin_flows_test.dart`, `responsive_screens_test.dart`, `role_and_members_test.dart`, `postingan_request_test.dart`, `postingan_edit_test.dart`, `kelas_edit_and_promote_test.dart`, `kalender_swipe_test.dart`, `auth_protection_test.dart`, `token_persistence_test.dart`, `pengumpulan_tugas_test.dart`, `oauth_test.dart`, dan `unit/utils_and_core_unit_test.dart` **100% lulus**. |

### Catatan 3 Kegagalan Pra-Revisi (Tidak Terkait Perubahan Ini)
Tiga skenario berikut sudah gagal sejak baseline sebelum revisi dilakukan dan sengaja tidak diubah perilakunya agar fitur lama tetap terjaga:
1. `test/lampiran_test.dart` – *opens link and uploaded file attachments on Materi detail* (aplikasi membuka file `.pdf` secara in-app melalui `FilePreviewScreen`, sedangkan test lama masih mengharapkan `url_launcher`).
2. `test/lampiran_test.dart` – *opens link attachments and uploads file immediately on Tugas detail* (penyebab sama: file `.pdf` dibuka oleh `FilePreviewScreen` in-app).
3. `test/list_pengumpulan_test.dart` – *unified Pengumpulan & Penilaian merges submissions + unsubmitted students, opens attachment, saves grades to API, and refreshes* (UI menampilkan tombol toggle `Lihat Lampiran (N)` terlipat secara default, sedangkan test lama mengharapkan URL lampiran langsung terlihat tanpa menekan tombol toggle terlebih dahulu).
