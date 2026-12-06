import 'package:flutter/foundation.dart';

/// Peran pengguna yang dikelola oleh admin.
enum AdminUserRole {
  guru('Guru'),
  siswa('Siswa');

  final String label;
  const AdminUserRole(this.label);
}

/// Pilihan urutan daftar penggunaan AI di halaman Admin Home.
enum AdminSortOption {
  nama('Nama'),
  aiTerbanyak('AI Terbanyak'),
  aiTersedikit('AI Tersedikit'),
  peran('Peran');

  final String label;
  const AdminSortOption(this.label);
}

/// Jenis item agenda pada kalender admin.
enum AdminAgendaKind { event, mapel }

/// Data pengguna (guru atau siswa) pada dashboard admin.
class AdminUser {
  final String id;
  final String username;
  final String email;
  final String phone;
  final String password;
  final AdminUserRole role;
  final String subtitle;
  final int aiUsageCount;

  const AdminUser({
    required this.id,
    required this.username,
    required this.email,
    required this.phone,
    required this.password,
    required this.role,
    required this.subtitle,
    this.aiUsageCount = 0,
  });

  String get displayNameWithRole => '$username (${role.label})';

  AdminUser copyWith({
    String? id,
    String? username,
    String? email,
    String? phone,
    String? password,
    AdminUserRole? role,
    String? subtitle,
    int? aiUsageCount,
  }) {
    return AdminUser(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      role: role ?? this.role,
      subtitle: subtitle ?? this.subtitle,
      aiUsageCount: aiUsageCount ?? this.aiUsageCount,
    );
  }
}

/// Data satu kartu agenda / event pada kalender admin.
class AdminAgendaItem {
  final String id;
  final DateTime date;
  final String title;
  final String timeRange;
  final String description;
  final String? eventName;
  final AdminAgendaKind kind;

  const AdminAgendaItem({
    required this.id,
    required this.date,
    required this.title,
    required this.timeRange,
    required this.description,
    this.eventName,
    required this.kind,
  });
}

/// Pengendali state untuk seluruh fitur Dashboard Admin (Home, Anggota, Kalender).
class AdminController extends ChangeNotifier {
  static const List<String> _monthNames = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  int _currentTab = 0;
  bool _homeShowGuru = true;
  bool _homeShowSiswa = true;
  AdminSortOption _homeSort = AdminSortOption.nama;

  bool _anggotaShowGuru = true;
  bool _anggotaShowSiswa = true;
  String _anggotaQuery = '';

  DateTime _focusedMonth = DateTime(2026, 9, 1);
  DateTime _selectedDate = DateTime(2026, 9, 1);

  int _nextId = 100;

  final List<AdminUser> _users = [
    const AdminUser(
      id: 'guru-1',
      username: 'Eko Kusnandar',
      email: 'ekokusnandar@smk2.sch.id',
      phone: '081234567890',
      password: 'password123',
      role: AdminUserRole.guru,
      subtitle: 'Pemrograman Web (Kelas X PPLG 1, X PPLG 2)',
      aiUsageCount: 12,
    ),
    const AdminUser(
      id: 'guru-2',
      username: 'Siti Aminah',
      email: 'sitiaminah@smk2.sch.id',
      phone: '081234567891',
      password: 'password123',
      role: AdminUserRole.guru,
      subtitle: 'Basis Data (Kelas XI PPLG 1, XI PPLG 2)',
      aiUsageCount: 8,
    ),
    const AdminUser(
      id: 'guru-3',
      username: 'Budi Santoso',
      email: 'budisantoso@smk2.sch.id',
      phone: '081234567892',
      password: 'password123',
      role: AdminUserRole.guru,
      subtitle: 'Pemrograman Mobile (Kelas XII PPLG 1)',
      aiUsageCount: 5,
    ),
    const AdminUser(
      id: 'siswa-1',
      username: 'Aji Sasongko',
      email: 'ajisasongko@smk2.sch.id',
      phone: '081298765430',
      password: 'password123',
      role: AdminUserRole.siswa,
      subtitle: 'Kelas X PPLG 1',
      aiUsageCount: 7,
    ),
    const AdminUser(
      id: 'siswa-2',
      username: 'Rina Wijaya',
      email: 'rinawijaya@smk2.sch.id',
      phone: '081298765431',
      password: 'password123',
      role: AdminUserRole.siswa,
      subtitle: 'Kelas X PPLG 2',
      aiUsageCount: 4,
    ),
    const AdminUser(
      id: 'siswa-3',
      username: 'Dimas Pratama',
      email: 'dimaspratama@smk2.sch.id',
      phone: '081298765432',
      password: 'password123',
      role: AdminUserRole.siswa,
      subtitle: 'Kelas XI PPLG 1',
      aiUsageCount: 3,
    ),
    const AdminUser(
      id: 'siswa-4',
      username: 'Putri Lestari',
      email: 'putrilestari@smk2.sch.id',
      phone: '081298765433',
      password: 'password123',
      role: AdminUserRole.siswa,
      subtitle: 'Kelas XI PPLG 2',
      aiUsageCount: 3,
    ),
  ];

  final List<AdminAgendaItem> _agendaItems = [
    AdminAgendaItem(
      id: 'ag-1',
      date: DateTime(2026, 9, 1),
      title: 'Mapel 1',
      timeRange: '01.00',
      description: 'Tugas 1',
      kind: AdminAgendaKind.mapel,
    ),
    AdminAgendaItem(
      id: 'ag-2',
      date: DateTime(2026, 9, 1),
      title: 'Event',
      timeRange: '08.00 - 15.15',
      description: 'Pengajian SMK 2',
      eventName: 'Pengajian',
      kind: AdminAgendaKind.event,
    ),
    AdminAgendaItem(
      id: 'ag-3',
      date: DateTime(2026, 9, 12),
      title: 'Mapel 2',
      timeRange: '09.00',
      description: 'Kuis Basis Data',
      kind: AdminAgendaKind.mapel,
    ),
    AdminAgendaItem(
      id: 'ag-4',
      date: DateTime(2026, 9, 12),
      title: 'Event',
      timeRange: '08.00 - 11.00',
      description: 'Rapat Koordinasi Guru',
      eventName: 'Rapat Guru',
      kind: AdminAgendaKind.event,
    ),
    AdminAgendaItem(
      id: 'ag-5',
      date: DateTime(2026, 9, 18),
      title: 'Event',
      timeRange: '07.30 - 12.00',
      description: 'Workshop AI untuk Guru dan Siswa',
      eventName: 'Workshop AI',
      kind: AdminAgendaKind.event,
    ),
  ];

  int get currentTab => _currentTab;
  bool get homeShowGuru => _homeShowGuru;
  bool get homeShowSiswa => _homeShowSiswa;
  AdminSortOption get homeSort => _homeSort;

  bool get anggotaShowGuru => _anggotaShowGuru;
  bool get anggotaShowSiswa => _anggotaShowSiswa;
  String get anggotaQuery => _anggotaQuery;

  DateTime get focusedMonth => _focusedMonth;
  DateTime get selectedDate => _selectedDate;

  int get totalGuru =>
      _users.where((u) => u.role == AdminUserRole.guru).length;

  int get totalSiswa =>
      _users.where((u) => u.role == AdminUserRole.siswa).length;

  int get totalGuruAi => _users
      .where((u) => u.role == AdminUserRole.guru)
      .fold(0, (sum, u) => sum + u.aiUsageCount);

  int get totalSiswaAi => _users
      .where((u) => u.role == AdminUserRole.siswa)
      .fold(0, (sum, u) => sum + u.aiUsageCount);

  int get totalAllAi => totalGuruAi + totalSiswaAi;

  int get totalEventsInFocusedMonth => _agendaItems
      .where(
        (item) =>
            item.kind == AdminAgendaKind.event &&
            item.date.year == _focusedMonth.year &&
            item.date.month == _focusedMonth.month,
      )
      .length;

  String get focusedMonthName => _monthNames[_focusedMonth.month - 1];

  String get focusedMonthYearLabel => '$focusedMonthName ${_focusedMonth.year}';

  List<AdminUser> get homeAiUsers {
    final filtered = _filterByRole(_users, _homeShowGuru, _homeShowSiswa);
    filtered.sort((a, b) {
      switch (_homeSort) {
        case AdminSortOption.nama:
          return a.username.toLowerCase().compareTo(b.username.toLowerCase());
        case AdminSortOption.aiTerbanyak:
          return b.aiUsageCount.compareTo(a.aiUsageCount);
        case AdminSortOption.aiTersedikit:
          return a.aiUsageCount.compareTo(b.aiUsageCount);
        case AdminSortOption.peran:
          final roleCmp = a.role.index.compareTo(b.role.index);
          if (roleCmp != 0) return roleCmp;
          return a.username.toLowerCase().compareTo(b.username.toLowerCase());
      }
    });
    return List.unmodifiable(filtered);
  }

  List<AdminUser> get filteredAnggotaUsers {
    final roleFiltered =
        _filterByRole(_users, _anggotaShowGuru, _anggotaShowSiswa);
    final query = _anggotaQuery.trim().toLowerCase();
    if (query.isEmpty) return List.unmodifiable(roleFiltered);

    return List.unmodifiable(
      roleFiltered.where(
        (u) =>
            u.username.toLowerCase().contains(query) ||
            u.email.toLowerCase().contains(query) ||
            u.subtitle.toLowerCase().contains(query) ||
            u.role.label.toLowerCase().contains(query),
      ),
    );
  }

  /// Menghasilkan daftar tanggal untuk grid kalender (Senin - Minggu).
  List<DateTime> get calendarGridDays {
    final firstOfMonth = DateTime(_focusedMonth.year, _focusedMonth.month, 1);
    final leadingDays = firstOfMonth.weekday - DateTime.monday;
    final startDate = firstOfMonth.subtract(Duration(days: leadingDays));

    final lastOfMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 0);
    final totalCells = leadingDays + lastOfMonth.day;
    final rows = (totalCells / 7).ceil();
    final cellCount = rows * 7;

    return List.generate(
      cellCount,
      (i) => DateTime(startDate.year, startDate.month, startDate.day + i),
    );
  }

  /// Agenda pada bulan yang sedang dibuka, dikelompokkan per tanggal (urutan kronologis).
  Map<int, List<AdminAgendaItem>> get agendaByDayInFocusedMonth {
    final monthItems = _agendaItems
        .where(
          (item) =>
              item.date.year == _focusedMonth.year &&
              item.date.month == _focusedMonth.month,
        )
        .toList()
      ..sort((a, b) => a.date.day.compareTo(b.date.day));

    final grouped = <int, List<AdminAgendaItem>>{};
    for (final item in monthItems) {
      grouped.putIfAbsent(item.date.day, () => []).add(item);
    }
    return grouped;
  }

  bool hasAgendaOnDate(DateTime date) {
    return _agendaItems.any((item) => isSameDate(item.date, date));
  }

  static bool isSameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  void setTab(int index) {
    if (index == _currentTab || index < 0 || index > 2) return;
    _currentTab = index;
    notifyListeners();
  }

  void toggleHomeRoleFilter(AdminUserRole role) {
    final next = _toggleRolePair(_homeShowGuru, _homeShowSiswa, role);
    _homeShowGuru = next.$1;
    _homeShowSiswa = next.$2;
    notifyListeners();
  }

  void toggleAnggotaRoleFilter(AdminUserRole role) {
    final next = _toggleRolePair(_anggotaShowGuru, _anggotaShowSiswa, role);
    _anggotaShowGuru = next.$1;
    _anggotaShowSiswa = next.$2;
    notifyListeners();
  }

  void setHomeSort(AdminSortOption option) {
    if (_homeSort == option) return;
    _homeSort = option;
    notifyListeners();
  }

  void setAnggotaQuery(String query) {
    if (_anggotaQuery == query) return;
    _anggotaQuery = query;
    notifyListeners();
  }

  void addUser({
    required String username,
    required String email,
    required String phone,
    required String password,
    required AdminUserRole role,
    String? subtitle,
  }) {
    final cleanSubtitle = (subtitle ?? '').trim();
    final defaultSubtitle =
        role == AdminUserRole.guru ? 'Pengajar SMK 2' : 'Kelas X PPLG 1';

    _users.insert(
      0,
      AdminUser(
        id: 'user-${_nextId++}',
        username: username.trim(),
        email: email.trim(),
        phone: phone.trim(),
        password: password,
        role: role,
        subtitle: cleanSubtitle.isEmpty ? defaultSubtitle : cleanSubtitle,
        aiUsageCount: 0,
      ),
    );
    notifyListeners();
  }

  void updateUser(
    String id, {
    required String username,
    required String email,
    required String phone,
    required String password,
    required AdminUserRole role,
    String? subtitle,
  }) {
    final index = _users.indexWhere((u) => u.id == id);
    if (index == -1) return;

    final current = _users[index];
    final cleanSubtitle = (subtitle ?? '').trim();
    _users[index] = current.copyWith(
      username: username.trim(),
      email: email.trim(),
      phone: phone.trim(),
      password: password,
      role: role,
      subtitle: cleanSubtitle.isEmpty ? current.subtitle : cleanSubtitle,
    );
    notifyListeners();
  }

  void deleteUser(String id) {
    final before = _users.length;
    _users.removeWhere((u) => u.id == id);
    if (_users.length != before) {
      notifyListeners();
    }
  }

  void previousMonth() {
    _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1, 1);
    _selectedDate = _focusedMonth;
    notifyListeners();
  }

  void nextMonth() {
    _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 1);
    _selectedDate = _focusedMonth;
    notifyListeners();
  }

  void selectDate(DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    _selectedDate = normalized;
    if (normalized.year != _focusedMonth.year ||
        normalized.month != _focusedMonth.month) {
      _focusedMonth = DateTime(normalized.year, normalized.month, 1);
    }
    notifyListeners();
  }

  void addEvent({
    required DateTime date,
    required String name,
    required String timeRange,
    required String description,
  }) {
    final normalized = DateTime(date.year, date.month, date.day);
    final cleanName = name.trim();
    final cleanDescription = description.trim();

    _agendaItems.add(
      AdminAgendaItem(
        id: 'event-${_nextId++}',
        date: normalized,
        title: 'Event',
        timeRange: timeRange.trim(),
        description: cleanDescription.isEmpty ? cleanName : cleanDescription,
        eventName: cleanName,
        kind: AdminAgendaKind.event,
      ),
    );
    _selectedDate = normalized;
    _focusedMonth = DateTime(normalized.year, normalized.month, 1);
    notifyListeners();
  }

  void deleteAgendaItem(String id) {
    final before = _agendaItems.length;
    _agendaItems.removeWhere((item) => item.id == id);
    if (_agendaItems.length != before) {
      notifyListeners();
    }
  }

  List<AdminUser> _filterByRole(
    List<AdminUser> source,
    bool showGuru,
    bool showSiswa,
  ) {
    return source.where((u) {
      if (u.role == AdminUserRole.guru) return showGuru;
      return showSiswa;
    }).toList();
  }

  /// Saat kedua peran aktif, memilih satu peran akan memfokuskan ke peran itu.
  /// Menekan peran yang sudah terfokus akan menampilkan kembali kedua peran.
  (bool, bool) _toggleRolePair(
    bool currentGuru,
    bool currentSiswa,
    AdminUserRole tapped,
  ) {
    if (currentGuru && currentSiswa) {
      return tapped == AdminUserRole.guru ? (true, false) : (false, true);
    }
    if (tapped == AdminUserRole.guru) {
      return currentGuru ? (true, true) : (true, false);
    }
    return currentSiswa ? (true, true) : (false, true);
  }
}
