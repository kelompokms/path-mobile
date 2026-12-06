import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path_mobile/features/admin/admin_controller.dart';
import 'package:path_mobile/features/admin/admin_screen.dart';
import 'package:path_mobile/features/auth/login/login_page.dart';
import 'package:path_mobile/features/main/main_shell.dart';

void main() {
  testWidgets('Login with admin routes to AdminScreen', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    await tester.enterText(find.byType(TextField).first, 'admin');
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    expect(find.byType(AdminScreen), findsOneWidget);
    expect(find.text('Rangkuman Statistik Sekolah'), findsOneWidget);
  });

  testWidgets('Login with regular user routes to MainShell', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    await tester.enterText(find.byType(TextField).first, 'siswa1');
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    expect(find.byType(MainShell), findsOneWidget);
  });

  testWidgets('Admin Home displays school stats, filters, and sorting', (
    tester,
  ) async {
    final controller = AdminController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(home: AdminScreen(controller: controller)),
    );

    expect(find.text('Admin'), findsOneWidget);
    expect(find.text('3 Guru'), findsOneWidget);
    expect(find.text('4 Siswa'), findsOneWidget);
    expect(find.text('Pakai AI: 25x'), findsOneWidget);
    expect(find.text('Pakai AI: 17x'), findsOneWidget);
    expect(find.text('42 Kali'), findsOneWidget);
    expect(find.text('3 Event'), findsOneWidget);

    // Filter to Guru only
    await tester.tap(find.widgetWithText(ElevatedButton, 'Guru'));
    await tester.pump();

    expect(find.text('Eko Kusnandar (Guru)'), findsOneWidget);
    expect(find.text('Aji Sasongko (Siswa)'), findsNothing);

    // Tap Guru again to show both Guru and Siswa
    await tester.tap(find.widgetWithText(ElevatedButton, 'Guru'));
    await tester.pump();

    expect(find.text('Aji Sasongko (Siswa)'), findsOneWidget);

    // Change sort dropdown to AI Terbanyak
    await tester.tap(find.text('Nama'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('AI Terbanyak').last);
    await tester.pumpAndSettle();

    expect(controller.homeAiUsers.first.username, 'Eko Kusnandar');
  });

  testWidgets('Admin Anggota supports search, add, edit, and delete', (
    tester,
  ) async {
    final controller = AdminController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(home: AdminScreen(controller: controller)),
    );

    // Switch to Anggota tab (center navbar destination)
    await tester.tap(find.byType(NavigationDestination).at(1));
    await tester.pumpAndSettle();

    expect(find.text('Daftar Guru dan Siswa'), findsOneWidget);

    // Search for Aji
    await tester.enterText(
      find.widgetWithText(
        TextField,
        'Cari nama guru/siswa, email, atau kelas',
      ),
      'Aji',
    );
    await tester.pump();
    expect(find.text('Aji Sasongko (Siswa)'), findsOneWidget);
    expect(find.text('Eko Kusnandar (Guru)'), findsNothing);

    // Clear search
    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();
    expect(find.text('Eko Kusnandar (Guru)'), findsOneWidget);

    // Open Tambah Pengguna form
    await tester.tap(find.text('Tambah data'));
    await tester.pumpAndSettle();
    expect(find.text('Tambah Pengguna'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'Siswa 1'), 'Dina');
    await tester.enterText(
      find.widgetWithText(TextField, 'siswa@gmail.com'),
      'dina@smk2.sch.id',
    );
    await tester.enterText(
      find.widgetWithText(TextField, '08123456789'),
      '08123000111',
    );
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Dina (Siswa)'), findsOneWidget);
    expect(controller.totalSiswa, 5);

    // Inspect user detail dialog
    await tester.tap(find.byIcon(Icons.info_outline).first);
    await tester.pumpAndSettle();
    expect(find.text('Tutup'), findsOneWidget);
    await tester.tap(find.text('Tutup'));
    await tester.pumpAndSettle();

    // Edit the newly created user (inserted at top of list)
    final dinaEditFinder = find.byIcon(Icons.edit_outlined).first;
    await tester.tap(dinaEditFinder);
    await tester.pumpAndSettle();
    expect(find.text('Edit Pengguna'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'Siswa 1'), 'Dina M');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Dina M (Siswa)'), findsOneWidget);

    // Delete the newly created user
    final dinaDeleteFinder = find.byIcon(Icons.delete_outline).first;
    await tester.tap(dinaDeleteFinder);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ya'));
    await tester.pumpAndSettle();

    expect(find.text('Dina M (Siswa)'), findsNothing);
    expect(controller.totalSiswa, 4);
  });

  testWidgets('Admin Kalender supports month switching and adding events', (
    tester,
  ) async {
    final controller = AdminController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(home: AdminScreen(controller: controller)),
    );

    // Switch to Kalender tab
    await tester.tap(find.byType(NavigationDestination).at(2));
    await tester.pumpAndSettle();

    expect(find.text('September 2026'), findsOneWidget);
    expect(find.text('Pengajian SMK 2'), findsOneWidget);

    // Switch month forward and back
    await tester.tap(find.byTooltip('Bulan berikutnya'));
    await tester.pump();
    expect(find.text('Oktober 2026'), findsOneWidget);

    await tester.tap(find.byTooltip('Bulan sebelumnya'));
    await tester.pump();
    expect(find.text('September 2026'), findsOneWidget);

    // Open Tambah Event Kalender
    await tester.tap(find.text('Tambah event'));
    await tester.pumpAndSettle();
    expect(find.text('Tambah Event Kalender'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextField, 'Pengajian'),
      'Pentas Seni',
    );
    await tester.enterText(
      find.widgetWithText(TextField, '08.00 - 10.00'),
      '09.00 - 14.00',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Pengajian di SMK 2'),
      'Pentas Seni SMK 2',
    );
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Pentas Seni SMK 2'), findsOneWidget);
    expect(controller.totalEventsInFocusedMonth, 4);

    // Tap newly added event card and delete it
    await tester.tap(find.text('Pentas Seni SMK 2'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hapus Event'));
    await tester.pumpAndSettle();

    expect(find.text('Pentas Seni SMK 2'), findsNothing);
    expect(controller.totalEventsInFocusedMonth, 3);
  });
}
