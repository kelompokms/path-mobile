import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:path_mobile/data/admin/admin_model.dart';
import 'package:path_mobile/data/admin/admin_repository.dart';
import 'package:path_mobile/data/kelas/kelas_repository.dart';
import 'package:path_mobile/data/pengajar/pengajar_repository.dart';
import 'package:path_mobile/data/profil/profil_repository.dart';
import 'package:path_mobile/routes/router.dart';
import 'package:path_mobile/ui/admin/admin_controller.dart';
import 'package:path_mobile/ui/admin/admin_kelas_screen.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/ui/core/class_card.dart';
import 'package:path_mobile/ui/core/class_header.dart';
import 'package:path_mobile/ui/core/page_frame.dart';
import 'package:path_mobile/ui/kelas/kelas_controller.dart';
import 'package:path_mobile/ui/kelas/kelas_screen.dart';
import 'package:path_mobile/ui/pengajar/pengajar_controller.dart';
<<<<<<< HEAD
import 'package:path_mobile/ui/pengajar/pengajar_detail_screen.dart';
import 'package:path_mobile/ui/pengajar/pengajar_screen.dart';
import 'package:path_mobile/ui/pengajar/pengajar_widgets.dart';
=======
import 'package:path_mobile/ui/pengajar/pengajar_screen.dart';
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
import 'package:path_mobile/ui/profil/profil_controller.dart';
import 'package:path_mobile/ui/profil/profil_screen.dart';
import 'package:path_mobile/utils/class_banner_helper.dart';
import 'package:path_mobile/utils/http_client.dart';

String _makeJwt({required int id, required String role}) {
  final header = base64Url.encode(utf8.encode('{"alg":"HS256","typ":"JWT"}'));
  final payload = base64Url.encode(
    utf8.encode(
      jsonEncode({
        'id': id,
        'role': role,
        'exp': DateTime.now()
                .add(const Duration(hours: 2))
                .millisecondsSinceEpoch ~/
            1000,
      }),
    ),
  );
  return '$header.$payload.sig';
}

Future<void> _pumpWithScale(
  WidgetTester tester,
  Widget child, {
  Size size = const Size(390, 844),
  double textScale = 1.0,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.lightTheme,
      builder: (context, w) {
        final mq = MediaQuery.of(context);
        return MediaQuery(
          data: mq.copyWith(textScaler: TextScaler.linear(textScale)),
          child: w!,
        );
      },
      home: Scaffold(body: child),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(() async {
    ClassBannerManager.setInstanceForTest(
      ClassBannerManager(
        store: MemoryClassBannerStore(),
        random: math.Random(42),
      ),
    );
    await ClassBannerManager.instance.initialize();
  });

  tearDown(() {
    ClassBannerManager.resetInstance();
  });

  group('Poin 1 - Typography scale & readability', () {
    test('AppTheme defines readable typography hierarchy', () {
      final textTheme = AppTheme.lightTheme.textTheme;
<<<<<<< HEAD
      expect(textTheme.headlineSmall!.fontSize, greaterThanOrEqualTo(24));
      expect(textTheme.titleLarge!.fontSize, greaterThanOrEqualTo(22));
      expect(textTheme.titleMedium!.fontSize, greaterThanOrEqualTo(19));
      expect(textTheme.titleSmall!.fontSize, greaterThanOrEqualTo(17));
      expect(textTheme.bodyLarge!.fontSize, greaterThanOrEqualTo(16.5));
      expect(textTheme.bodyMedium!.fontSize, greaterThanOrEqualTo(15.5));
      expect(textTheme.bodySmall!.fontSize, greaterThanOrEqualTo(14.5));
      expect(textTheme.labelLarge!.fontSize, greaterThanOrEqualTo(15.5));
      expect(textTheme.labelMedium!.fontSize, greaterThanOrEqualTo(14));
      expect(textTheme.labelSmall!.fontSize, greaterThanOrEqualTo(13.5));
=======
      expect(textTheme.headlineSmall!.fontSize, greaterThanOrEqualTo(22));
      expect(textTheme.titleLarge!.fontSize, greaterThanOrEqualTo(20));
      expect(textTheme.titleMedium!.fontSize, greaterThanOrEqualTo(17));
      expect(textTheme.titleSmall!.fontSize, greaterThanOrEqualTo(15));
      expect(textTheme.bodyLarge!.fontSize, greaterThanOrEqualTo(15));
      expect(textTheme.bodyMedium!.fontSize, greaterThanOrEqualTo(14));
      expect(textTheme.bodySmall!.fontSize, greaterThanOrEqualTo(13));
      expect(textTheme.labelLarge!.fontSize, greaterThanOrEqualTo(14));
      expect(textTheme.labelMedium!.fontSize, greaterThanOrEqualTo(12.5));
      expect(textTheme.labelSmall!.fontSize, greaterThanOrEqualTo(12));
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
    });

    testWidgets('core headers and cards render without overflow at 320px @ 1.6x',
        (tester) async {
      const sampleClass = ClassItem(
        title: 'Pemrograman Perangkat Bergerak Lanjutan',
        description:
            'Mempelajari Flutter, state management, integrasi API, dan pengujian.',
        grade: 'Kelas XII • 2026/2027',
        teacher: 'Pengampu: Ibu Sari Dewi, M.Kom.',
        code: 'MOB12A',
        isGuru: true,
      );

      await _pumpWithScale(
        tester,
        ListView(
          padding: const EdgeInsets.all(12),
          children: [
            ClassDetailHeader(
              classData: sampleClass,
              showCodePill: true,
              onEditClass: () {},
              onChangeBanner: () {},
              onChangePengampu: () {},
            ),
            const SizedBox(height: 12),
            const MaterialDetailHeader(
              categoryLabel: 'Materi Pembelajaran',
              categoryIcon: Icons.menu_book_outlined,
              title: 'Pengenalan Arsitektur Clean Flutter untuk Aplikasi Sekolah',
              secondaryBadge: 'Kelas XII',
              metaItems: [
                DetailHeaderMeta(
                  icon: Icons.person_outline_rounded,
                  label: 'Ibu Sari Dewi',
                ),
                DetailHeaderMeta(
                  icon: Icons.calendar_today_outlined,
                  label: '12 April 2026',
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClassCard(
              data: sampleClass,
              onTap: () {},
              menuItems: [(label: 'Ubah banner kelas', onSelected: () {})],
            ),
          ],
        ),
        size: const Size(320, 480),
        textScale: 1.6,
      );

      expect(find.byType(ClassDetailHeader), findsOneWidget);
      await tester.scrollUntilVisible(
        find.byType(MaterialDetailHeader),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.byType(MaterialDetailHeader), findsOneWidget);
      await tester.scrollUntilVisible(
        find.byType(ClassCard),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.byType(ClassCard), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('Poin 2 - Redesigned Class & Material headers', () {
    testWidgets('Murid ClassDetailScreen and MateriDetailScreen use new headers',
        (tester) async {
      final client = HttpClient(
        token: _makeJwt(id: 20, role: 'murid'),
        client: MockClient((request) async {
          if (request.url.path == '/kelas/MAT10A/posts' &&
              request.url.queryParameters['tipe'] == '2') {
            return http.Response(
              jsonEncode([
                {
                  'id': 1,
                  'judul': 'Persamaan Kuadrat',
                  'deskripsi': 'Penjelasan lengkap akar-akar persamaan kuadrat.',
                  'tipe_id': 2,
                  'lampiran': [],
                  'dibuat': '2026-04-10T08:00:00Z',
                },
              ]),
              200,
            );
          }
          if (request.url.path == '/kelas/MAT10A/posts') {
            return http.Response(jsonEncode([]), 200);
          }
          if (request.url.path == '/kelas/MAT10A/anggota') {
            return http.Response(jsonEncode([]), 200);
          }
          return http.Response('{}', 404);
        }),
      );
      final ctrl = KelasController(KelasRepository(client));
      addTearDown(ctrl.dispose);

      await _pumpWithScale(
        tester,
        ClassDetailScreen(
          classData: const ClassItem(
            title: 'Matematika Wajib',
            description: 'Kelas matematika wajib semester genap',
            grade: 'Kelas X',
            teacher: 'Pak Budi',
            code: 'MAT10A',
          ),
          breadcrumb: const ['Kelas', 'Matematika Wajib'],
          controller: ctrl,
        ),
      );

      expect(find.byType(ClassDetailHeader), findsOneWidget);
      expect(find.text('Kode: MAT10A'), findsOneWidget);
      expect(find.text('Matematika Wajib'), findsOneWidget);
      // Murid cannot see banner or edit buttons
      expect(find.byTooltip('Ubah banner kelas'), findsNothing);
      expect(find.byTooltip('Edit kelas'), findsNothing);

      // Open Materi detail and verify MaterialDetailHeader
      await tester.tap(find.text('Persamaan Kuadrat'));
      await tester.pumpAndSettle();
      expect(find.byType(MaterialDetailHeader), findsOneWidget);
      expect(find.text('Materi'), findsAtLeastNWidgets(1));
      expect(find.text('Persamaan Kuadrat'), findsAtLeastNWidgets(1));
    });
<<<<<<< HEAD

    testWidgets(
      'PengajarDetailScreen uses Option A header (code pill in header, standalone Buat Materi, no ClassCodeCard)',
      (tester) async {
        final client = HttpClient(
          token: _makeJwt(id: 1, role: 'guru'),
          client: MockClient((request) async {
            if (request.url.path == '/kelas/KLS10A/posts') {
              return http.Response(jsonEncode([]), 200);
            }
            if (request.url.path == '/kelas/KLS10A/anggota') {
              return http.Response(jsonEncode([]), 200);
            }
            return http.Response('{}', 404);
          }),
        );
        final ctrl = PengajarController(PengajarRepository(client));
        addTearDown(ctrl.dispose);

        await _pumpWithScale(
          tester,
          PengajarDetailScreen(
            classData: const ClassItem(
              title: 'Pemrograman Mobile',
              description: 'Kelas pengajar opsi A',
              grade: 'Kelas XII',
              teacher: 'Ibu Sari',
              code: 'KLS10A',
              isGuru: true,
            ),
            controller: ctrl,
          ),
          size: const Size(320, 480),
          textScale: 1.6,
        );

        expect(find.byType(ClassDetailHeader), findsOneWidget);
        expect(find.text('Kode: KLS10A'), findsOneWidget);
        expect(find.byType(ClassCodeCard), findsNothing);
        expect(find.widgetWithText(FilledButton, 'Buat Materi'), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.tap(find.text('Kode: KLS10A'));
        await tester.pumpAndSettle();
        expect(find.text('Salin Kode'), findsOneWidget);
        expect(find.text('Salin Link Undangan'), findsOneWidget);
      },
    );
=======
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
  });

  group('Poin 3 - Kick Murid feature & role authorization', () {
    testWidgets(
      'Guru can kick student with confirmation dialog, persists DELETE to API, and refreshes list',
      (tester) async {
        final members = <Map<String, dynamic>>[
          {
            'pengguna_id': 1,
            'nama': 'Guru Utama',
            'email': 'guru@sekolah.id',
            'guru': true,
            'utama': true,
          },
          {
            'pengguna_id': 20,
            'nama': 'Budi Santoso',
            'email': 'budi@sekolah.id',
            'guru': false,
            'utama': false,
          },
          {
            'pengguna_id': 21,
            'nama': 'Siti Rahma',
            'email': 'siti@sekolah.id',
            'guru': false,
            'utama': false,
          },
        ];
        final deleteCalls = <String>[];

        final client = HttpClient(
          token: _makeJwt(id: 1, role: 'guru'),
          client: MockClient((request) async {
            if (request.url.path == '/kelas/MAT10A/posts') {
              return http.Response(jsonEncode([]), 200);
            }
            if (request.method == 'GET' &&
                request.url.path == '/kelas/MAT10A/anggota') {
              return http.Response(jsonEncode(members), 200);
            }
            if (request.method == 'DELETE' &&
                request.url.path == '/kelas/MAT10A/anggota/20') {
              deleteCalls.add(request.url.path);
              members.removeWhere((m) => m['pengguna_id'] == 20);
              return http.Response('', 204);
            }
            return http.Response('{}', 404);
          }),
        );

        final ctrl = PengajarController(PengajarRepository(client));
        addTearDown(ctrl.dispose);

        await _pumpWithScale(
          tester,
          PengajarDetailScreen(
            classData: const ClassItem(
              title: 'Matematika X',
              grade: 'Kelas X',
              code: 'MAT10A',
              isGuru: true,
            ),
            controller: ctrl,
            initialTab: 2,
          ),
        );

        expect(find.text('Budi Santoso'), findsOneWidget);
        expect(find.text('Siti Rahma'), findsOneWidget);

        // Open menu on Budi and cancel confirmation first
        await tester.tap(find.byKey(const ValueKey('murid_menu_20')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Keluarkan dari kelas'));
        await tester.pumpAndSettle();
        expect(find.text('Keluarkan Murid'), findsOneWidget);

        await tester.tap(find.widgetWithText(ElevatedButton, 'Tidak'));
        await tester.pumpAndSettle();
        expect(deleteCalls, isEmpty);
        expect(find.text('Budi Santoso'), findsOneWidget);

        // Open menu on Budi again and confirm kick
        await tester.tap(find.byKey(const ValueKey('murid_menu_20')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Keluarkan dari kelas'));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(ElevatedButton, 'Ya'));
        await tester.pumpAndSettle();

        expect(deleteCalls, ['/kelas/MAT10A/anggota/20']);
        expect(find.text('Budi Santoso'), findsNothing);
        expect(find.text('Siti Rahma'), findsOneWidget);
        expect(
          find.text('Budi Santoso berhasil dikeluarkan dari kelas'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Admin can kick student from AdminKelasDetailScreen and regular Murid cannot see kick action',
      (tester) async {
        final members = <Map<String, dynamic>>[
          {
            'pengguna_id': 2,
            'nama': 'Guru Pengampu',
            'email': 'pengampu@sekolah.id',
            'guru': true,
            'utama': true,
          },
          {
            'pengguna_id': 30,
            'nama': 'Andi Wijaya',
            'email': 'andi@sekolah.id',
            'guru': false,
            'utama': false,
          },
        ];
        final deleteCalls = <String>[];

        final adminClient = HttpClient(
          token: _makeJwt(id: 99, role: 'admin'),
          client: MockClient((request) async {
            if (request.url.path == '/kelas/DKV10A/posts') {
              return http.Response(jsonEncode([]), 200);
            }
            if (request.method == 'GET' &&
                request.url.path == '/kelas/DKV10A/anggota') {
              return http.Response(jsonEncode(members), 200);
            }
            if (request.method == 'DELETE' &&
                request.url.path == '/kelas/DKV10A/anggota/30') {
              deleteCalls.add(request.url.path);
              members.removeWhere((m) => m['pengguna_id'] == 30);
              return http.Response(jsonEncode({'message': 'removed'}), 200);
            }
            return http.Response('{}', 404);
          }),
        );

        await _pumpWithScale(
          tester,
          AdminKelasDetailScreen(
            kelas: const AdminKelasModel(
              id: 5,
              nama: 'X DKV 1',
              tingkat: 10,
              tahunAjaran: '2026/2027',
              kodeKelas: 'DKV10A',
              pengampu: 2,
              namaPengampu: 'Guru Pengampu',
            ),
            kelasRepository: KelasRepository(adminClient),
          ),
        );

        await tester.tap(find.text('Anggota'));
        await tester.pumpAndSettle();
        expect(find.text('Andi Wijaya'), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('murid_menu_30')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Keluarkan dari kelas'));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(ElevatedButton, 'Ya'));
        await tester.pumpAndSettle();

        expect(deleteCalls, ['/kelas/DKV10A/anggota/30']);
        expect(find.text('Andi Wijaya'), findsNothing);

        // Regular Murid view must NOT display Opsi anggota / Keluarkan dari kelas
        final muridClient = HttpClient(
          token: _makeJwt(id: 31, role: 'murid'),
          client: MockClient((request) async {
            if (request.url.path == '/kelas/DKV10A/posts') {
              return http.Response(jsonEncode([]), 200);
            }
            if (request.url.path == '/kelas/DKV10A/anggota') {
              return http.Response(
                jsonEncode([
                  {
                    'pengguna_id': 31,
                    'nama': 'Murid Biasa',
                    'email': 'murid@sekolah.id',
                    'guru': false,
                    'utama': false,
                  },
                  {
                    'pengguna_id': 32,
                    'nama': 'Teman Sekelas',
                    'email': 'teman@sekolah.id',
                    'guru': false,
                    'utama': false,
                  },
                ]),
                200,
              );
            }
            return http.Response('{}', 404);
          }),
        );
        final muridCtrl = KelasController(KelasRepository(muridClient));
        addTearDown(muridCtrl.dispose);

        await _pumpWithScale(
          tester,
          ClassDetailScreen(
            classData: const ClassItem(
              title: 'X DKV 1',
              grade: 'Kelas X',
              code: 'DKV10A',
            ),
            breadcrumb: const ['Kelas', 'X DKV 1'],
            controller: muridCtrl,
            initialTab: 2,
          ),
        );

        expect(find.text('Teman Sekelas'), findsOneWidget);
        expect(find.byTooltip('Opsi anggota'), findsNothing);
        expect(find.text('Keluarkan dari kelas'), findsNothing);
      },
    );
  });

  group('Poin 4 - Simplify Edit Profil screen', () {
    testWidgets(
      'EditProfilScreen removes Bantuan button while preserving profile editing and ProfilScreen keeps Bantuan',
      (tester) async {
        String? savedPhone;
        final client = HttpClient(
          token: _makeJwt(id: 10, role: 'murid'),
          client: MockClient((request) async {
            if (request.method == 'GET' && request.url.path == '/pengguna') {
              return http.Response(
                jsonEncode({
                  'username': 'Rina Putri',
                  'email': 'rina@sekolah.id',
                  'phone': savedPhone ?? '+628123456789',
                }),
                200,
              );
            }
            if (request.method == 'PATCH' &&
                request.url.path == '/pengguna/phone') {
              final body = jsonDecode(request.body) as Map<String, dynamic>;
              savedPhone = body['phone'] as String?;
              return http.Response(
                jsonEncode({
                  'data': {
                    'username': 'Rina Putri',
                    'email': 'rina@sekolah.id',
                    'phone': savedPhone,
                  },
                }),
                200,
              );
            }
            return http.Response('{}', 404);
          }),
        );
        final ctrl = ProfilController(ProfilRepository(client));
        addTearDown(ctrl.dispose);

        await _pumpWithScale(tester, ProfilScreen(controller: ctrl));
        expect(find.text('Bantuan'), findsOneWidget);

        await tester.tap(find.text('Edit profil'));
        await tester.pumpAndSettle();

        expect(find.text('Edit Profil'), findsAtLeastNWidgets(1));
        expect(find.text('Bantuan'), findsNothing);
        expect(find.byKey(const Key('edit_profile_photo_button')), findsOneWidget);

        // Phone editing still works
        final phoneField = find.widgetWithText(TextField, '+628123456789');
        await tester.enterText(phoneField, '+6281999888777');
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('edit_profil_save_button')));
        await tester.pumpAndSettle();

        expect(savedPhone, '+6281999888777');
        expect(find.text('Profil disimpan'), findsOneWidget);
      },
    );
  });

  group('Poin 5 - Single-column full-width vertical class lists', () {
    testWidgets(
      'KelasScreen, PengajarScreen, and AdminKelasScreen render full-width 1-column vertical ClassCard lists',
      (tester) async {
        final client = HttpClient(
          token: _makeJwt(id: 1, role: 'admin'),
          client: MockClient((request) async {
            if (request.url.path == '/kelas') {
              return http.Response(
                jsonEncode([
                  {
                    'id': 1,
                    'nama': 'Matematika X',
                    'deskripsi': 'Aljabar dan geometri',
                    'tingkat': 10,
                    'tahun_ajaran': '2026/2027',
                    'kode_kelas': 'MAT10A',
                    'pengampu': 1,
                    'guru': false,
                  },
                  {
                    'id': 2,
                    'nama': 'Fisika XI',
                    'deskripsi': 'Mekanika dan gelombang',
                    'tingkat': 11,
                    'tahun_ajaran': '2026/2027',
                    'kode_kelas': 'FIS11B',
                    'pengampu': 1,
                    'guru': false,
                  },
                ]),
                200,
              );
            }
            if (request.url.path == '/admin/kelas') {
              return http.Response(
                jsonEncode([
                  {
                    'id': 10,
                    'nama': 'X PPLG 1',
                    'deskripsi': 'Pemrograman dasar',
                    'tingkat': 10,
                    'tahun_ajaran': '2026/2027',
                    'kode_kelas': 'PPLG10',
                    'pengampu': 2,
                    'nama_pengampu': 'Pak Adi',
                  },
                  {
                    'id': 11,
                    'nama': 'XI RPL 2',
                    'deskripsi': 'Basis data lanjutan',
                    'tingkat': 11,
                    'tahun_ajaran': '2026/2027',
                    'kode_kelas': 'RPL11B',
                    'pengampu': 3,
                    'nama_pengampu': 'Bu Dina',
                  },
                ]),
                200,
              );
            }
            return http.Response(jsonEncode([]), 200);
          }),
        );

        final kelasCtrl = KelasController(KelasRepository(client));
        addTearDown(kelasCtrl.dispose);

        await _pumpWithScale(
          tester,
          KelasScreen(controller: kelasCtrl),
          size: const Size(800, 900),
        );

        expect(find.byType(GridView), findsNothing);
        final cards = tester.widgetList<ClassCard>(find.byType(ClassCard)).toList();
        expect(cards, hasLength(2));
        final firstRect = tester.getRect(find.byWidget(cards[0]));
        final secondRect = tester.getRect(find.byWidget(cards[1]));
        expect(secondRect.top, greaterThan(firstRect.bottom));
        expect(firstRect.width, greaterThan(700));
        expect(find.text('Kode: MAT10A'), findsOneWidget);
        expect(find.text('Aljabar dan geometri'), findsOneWidget);

        // AdminKelasScreen also uses single-column vertical list
        final adminCtrl = AdminController(AdminRepository(client));
        addTearDown(adminCtrl.dispose);

        await _pumpWithScale(
          tester,
          AdminKelasScreen(
            controller: adminCtrl,
            kelasRepository: KelasRepository(client),
          ),
          size: const Size(800, 900),
        );

        expect(find.byType(GridView), findsNothing);
        final adminCards =
            tester.widgetList<ClassCard>(find.byType(ClassCard)).toList();
        expect(adminCards, hasLength(2));
        final aFirst = tester.getRect(find.byWidget(adminCards[0]));
        final aSecond = tester.getRect(find.byWidget(adminCards[1]));
        expect(aSecond.top, greaterThan(aFirst.bottom));
        expect(aFirst.width, greaterThan(700));
      },
    );
  });

  group('Poin 6 - Class banner customization & random defaults', () {
    test(
      'assigns random non-consecutive default banners and persists per-class choices across restart',
      () async {
        final sharedStore = MemoryClassBannerStore();
        final mgr1 = ClassBannerManager(
          store: sharedStore,
          random: math.Random(7),
        );
        await mgr1.initialize();

        final picked = <String>[];
        for (var i = 0; i < 6; i++) {
          final next = mgr1.pickRandomDefaultBanner();
          expect(ClassBannerManager.findPreset(next), isNotNull);
          if (picked.isNotEmpty) {
            expect(next, isNot(equals(picked.last)));
          }
          picked.add(next);
        }

        // Resolve default for two classes and verify persistence across restart
        final b1 = mgr1.resolveBannerForClass('KLS001');
        final b2 = mgr1.resolveBannerForClass('KLS002');
        expect(b1, isNot(equals(b2)));

        // Wait for fire-and-forget async store writes to complete
        await Future<void>.delayed(Duration.zero);

        // Update only KLS001 banner
        final chosen = classBannerPresets.last.assetPath;
        await mgr1.saveBannerForClass('KLS001', chosen);

        // Simulate app restart with a fresh ClassBannerManager reading the same store
        final mgr2 = ClassBannerManager(
          store: sharedStore,
          random: math.Random(99),
        );
        await mgr2.initialize();

        expect(mgr2.resolveBannerForClass('KLS001'), equals(chosen));
        expect(mgr2.resolveBannerForClass('KLS002'), equals(b2));
      },
    );

    testWidgets(
      'Guru can change banner for a single class via picker dialog and save to backend',
      (tester) async {
        String? patchedPath;
        Map<String, dynamic>? patchedBody;
        final classes = <Map<String, dynamic>>[
          {
            'id': 1,
            'nama': 'Biologi X',
            'deskripsi': 'Biologi dasar',
            'tingkat': 10,
            'tahun_ajaran': '2026/2027',
            'kode_kelas': 'BIO10A',
            'pengampu': 1,
            'guru': true,
            'banner': classBannerPresets[0].assetPath,
          },
          {
            'id': 2,
            'nama': 'Kimia XI',
            'deskripsi': 'Kimia organik',
            'tingkat': 11,
            'tahun_ajaran': '2026/2027',
            'kode_kelas': 'KIM11A',
            'pengampu': 1,
            'guru': true,
            'banner': classBannerPresets[1].assetPath,
          },
        ];

        final client = HttpClient(
          token: _makeJwt(id: 1, role: 'guru'),
          client: MockClient((request) async {
            if (request.method == 'GET' && request.url.path == '/kelas') {
              return http.Response(jsonEncode(classes), 200);
            }
            if (request.method == 'PATCH' &&
                request.url.path == '/kelas/BIO10A/banner') {
              patchedPath = request.url.path;
              patchedBody = jsonDecode(request.body) as Map<String, dynamic>;
              classes[0]['banner'] = patchedBody!['banner'];
              return http.Response(jsonEncode(classes[0]), 200);
            }
            return http.Response('{}', 404);
          }),
        );

        final ctrl = PengajarController(PengajarRepository(client));
        addTearDown(ctrl.dispose);

        await _pumpWithScale(tester, PengajarScreen(controller: ctrl));

        final bioCard = find.ancestor(
          of: find.text('Biologi X'),
          matching: find.byType(ClassCard),
        );
        await tester.tap(
          find.descendant(
            of: bioCard,
            matching: find.byIcon(Icons.more_vert),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Ubah banner kelas'));
        await tester.pumpAndSettle();

        final targetPreset = classBannerPresets[3];
        await tester.tap(find.byKey(ValueKey('banner_option_${targetPreset.id}')));
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('banner_picker_save_button')));
        await tester.pumpAndSettle();

        expect(patchedPath, '/kelas/BIO10A/banner');
        expect(patchedBody?['banner'], targetPreset.assetPath);
        expect(
          ClassBannerManager.instance.resolveBannerForClass('BIO10A'),
          targetPreset.assetPath,
        );
        expect(
          ClassBannerManager.instance.resolveBannerForClass(
            'KIM11A',
            backendBanner: classBannerPresets[1].assetPath,
          ),
          classBannerPresets[1].assetPath,
        );
        expect(find.byType(SnackBar), findsOneWidget);
        expect(find.text('Banner kelas berhasil diperbarui'), findsOneWidget);
      },
    );
  });

  group('Poin 7 - Admin Logout moved to navbar', () {
    HttpClient createAdminClient() {
      return HttpClient(
        token: _makeJwt(id: 99, role: 'admin'),
        client: MockClient((request) async {
          if (request.url.path == '/admin/pengguna') {
            return http.Response(jsonEncode([]), 200);
          }
          if (request.url.path == '/admin/ai-usage') {
            return http.Response(jsonEncode([]), 200);
          }
          if (request.url.path == '/admin/ai/usage') {
            return http.Response(jsonEncode({}), 200);
          }
          if (request.url.path == '/kalender-akademik') {
            return http.Response(jsonEncode([]), 200);
          }
          if (request.url.path == '/profil') {
            return http.Response(
              jsonEncode({'username': 'Admin', 'email': 'admin@sekolah.id'}),
              200,
            );
          }
          return http.Response(jsonEncode([]), 200);
        }),
      );
    }

    testWidgets(
      'Admin logout is in BottomNavigationBar on mobile and NOT in PageFrame content header',
      (tester) async {
        final client = createAdminClient();
        final router = createRouter(httpClient: client);
        addTearDown(router.dispose);

        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          MaterialApp.router(theme: AppTheme.lightTheme, routerConfig: router),
        );
        await tester.pumpAndSettle();

        expect(
          find.descendant(
            of: find.byType(PageFrame),
            matching: find.byIcon(Icons.logout),
          ),
          findsNothing,
        );
        expect(
          find.descendant(
            of: find.byType(BottomNavigationBar),
            matching: find.byKey(const Key('admin_navbar_logout_button')),
          ),
          findsOneWidget,
        );

        // Cancel logout keeps session active
        await tester.tap(find.byKey(const Key('admin_navbar_logout_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(ElevatedButton, 'Tidak'));
        await tester.pumpAndSettle();
        expect(client.isAuthenticated, isTrue);

        // Confirm logout clears session and routes to /login
        await tester.tap(find.byKey(const Key('admin_navbar_logout_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(ElevatedButton, 'Ya'));
        await tester.pumpAndSettle();
        expect(client.isAuthenticated, isFalse);
        expect(router.routeInformationProvider.value.uri.path, '/login');
      },
    );

    testWidgets(
      'Admin logout is in NavigationRail on desktop and logs out cleanly',
      (tester) async {
        final client = createAdminClient();
        final router = createRouter(httpClient: client);
        addTearDown(router.dispose);

        tester.view.physicalSize = const Size(1200, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          MaterialApp.router(theme: AppTheme.lightTheme, routerConfig: router),
        );
        await tester.pumpAndSettle();

        expect(
          find.descendant(
            of: find.byType(PageFrame),
            matching: find.byIcon(Icons.logout),
          ),
          findsNothing,
        );
        expect(
          find.descendant(
            of: find.byType(NavigationRail),
            matching: find.byKey(const Key('admin_navbar_logout_button')),
          ),
          findsOneWidget,
        );

        await tester.tap(find.byKey(const Key('admin_navbar_logout_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(ElevatedButton, 'Ya'));
        await tester.pumpAndSettle();

        expect(client.isAuthenticated, isFalse);
        expect(router.routeInformationProvider.value.uri.path, '/login');
      },
    );
  });
}
