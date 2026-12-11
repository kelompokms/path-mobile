# Panduan Kontribusi — PATH Mobile

Terima kasih telah berkontribusi pada pengembangan **PATH Mobile**. Berikut panduan singkat agar kolaborasi tetap rapi dan konsisten.

## Alur Kerja Branch

1. Pastikan branch `main` lokal sudah sinkron dengan repository terbaru:
   ```bash
   git checkout main
   git pull origin main
   ```
2. Buat branch baru sesuai jenis pekerjaan:
   - Fitur baru: `feat/<nama-fitur>` (contoh: `feat/kalender-agenda`)
   - Perbaikan bug / tampilan: `fix/<nama-perbaikan>` (contoh: `fix/class-grid-single-column`)
   - Dokumentasi: `docs/<topik>` (contoh: `docs/update-readme`)
3. Lakukan perubahan secara terfokus — hindari mengubah struktur file lain di luar cakupan tugas.

## Standar Kode & Pengecekan

Sebelum membuat commit atau Pull Request, pastikan:
- Kode diformat rapi menggunakan `dart format .`
- Tidak ada warning/error baru pada `flutter analyze`
- Pengujian terkait lulus saat dijalankan dengan `flutter test`

## Format Pesan Commit

Gunakan awalan konvensional agar riwayat commit mudah dibaca:
- `feat:` untuk penambahan fitur baru
- `fix:` untuk perbaikan bug atau penyesuaian UI
- `refactor:` untuk perapian kode tanpa mengubah perilaku
- `docs:` untuk pembaruan dokumentasi
- `test:` untuk penambahan atau pembaruan pengujian

## Pull Request

Saat membuka Pull Request:
- Jelaskan secara singkat **apa yang diubah** dan **alasan perubahannya**.
- Sertakan tangkapan layar (*screenshot*) apabila perubahan menyangkut tampilan UI.
- Pastikan tidak ada konflik merge dengan branch target.
