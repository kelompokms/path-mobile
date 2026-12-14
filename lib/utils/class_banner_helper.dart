import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Metadata for a built-in class banner SVG asset bundled with the app.
class ClassBannerPreset {
  final String id;
  final String label;
  final String assetPath;
  final Color primaryColor;
  final Color secondaryColor;
  final IconData icon;

  const ClassBannerPreset({
    required this.id,
    required this.label,
    required this.assetPath,
    required this.primaryColor,
    required this.secondaryColor,
    required this.icon,
  });
}

/// Built-in banner asset catalog used for manual selection and random defaults.
const List<ClassBannerPreset> classBannerPresets = [
  ClassBannerPreset(
    id: 'banner_ocean',
    label: 'Biru Samudra',
    assetPath: 'assets/banners/banner_ocean.svg',
    primaryColor: Color(0xFF1E88E5),
    secondaryColor: Color(0xFF0D47A1),
    icon: Icons.menu_book_rounded,
  ),
  ClassBannerPreset(
    id: 'banner_emerald',
    label: 'Hijau Zamrud',
    assetPath: 'assets/banners/banner_emerald.svg',
    primaryColor: Color(0xFF2E7D32),
    secondaryColor: Color(0xFF0F3D19),
    icon: Icons.devices_rounded,
  ),
  ClassBannerPreset(
    id: 'banner_sunset',
    label: 'Jingga Senja',
    assetPath: 'assets/banners/banner_sunset.svg',
    primaryColor: Color(0xFFFB8C00),
    secondaryColor: Color(0xFFD84315),
    icon: Icons.lightbulb_outline_rounded,
  ),
  ClassBannerPreset(
    id: 'banner_indigo',
    label: 'Nila Akademik',
    assetPath: 'assets/banners/banner_indigo.svg',
    primaryColor: Color(0xFF3949AB),
    secondaryColor: Color(0xFF1A237E),
    icon: Icons.school_rounded,
  ),
  ClassBannerPreset(
    id: 'banner_teal',
    label: 'Toska Sains',
    assetPath: 'assets/banners/banner_teal.svg',
    primaryColor: Color(0xFF00897B),
    secondaryColor: Color(0xFF004D40),
    icon: Icons.science_rounded,
  ),
  ClassBannerPreset(
    id: 'banner_crimson',
    label: 'Merah Rubi',
    assetPath: 'assets/banners/banner_crimson.svg',
    primaryColor: Color(0xFFD81B60),
    secondaryColor: Color(0xFF880E4F),
    icon: Icons.public_rounded,
  ),
  ClassBannerPreset(
    id: 'banner_violet',
    label: 'Ungu Kreatif',
    assetPath: 'assets/banners/banner_violet.svg',
    primaryColor: Color(0xFF8E24AA),
    secondaryColor: Color(0xFF4A148C),
    icon: Icons.palette_outlined,
  ),
  ClassBannerPreset(
    id: 'banner_slate',
    label: 'Abu Modern',
    assetPath: 'assets/banners/banner_slate.svg',
    primaryColor: Color(0xFF455A64),
    secondaryColor: Color(0xFF263238),
    icon: Icons.architecture_rounded,
  ),
];

/// Persistence contract for class banner selections and last random assignment.
abstract class ClassBannerStore {
  Future<Map<String, String>> readClassBanners();
  Future<void> writeClassBanners(Map<String, String> banners);
  Future<String?> readLastRandomBanner();
  Future<void> writeLastRandomBanner(String banner);
}

/// Persistent storage backed by [FlutterSecureStorage] so banners survive app restarts.
class SecureClassBannerStore implements ClassBannerStore {
  static const String bannersKey = 'path_mobile_class_banners';
  static const String lastRandomKey = 'path_mobile_last_random_banner';

  final FlutterSecureStorage _storage;

  const SecureClassBannerStore({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  @override
  Future<Map<String, String>> readClassBanners() async {
    try {
      final raw = await _storage.read(key: bannersKey);
      if (raw == null || raw.trim().isEmpty) return {};
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return {};
      final out = <String, String>{};
      decoded.forEach((key, value) {
        final k = key.toString().trim().toUpperCase();
        final v = value?.toString().trim() ?? '';
        if (k.isNotEmpty && v.isNotEmpty) {
          out[k] = v;
        }
      });
      return out;
    } catch (_) {
      return {};
    }
  }

  @override
  Future<void> writeClassBanners(Map<String, String> banners) async {
    try {
      await _storage.write(key: bannersKey, value: jsonEncode(banners));
    } catch (_) {}
  }

  @override
  Future<String?> readLastRandomBanner() async {
    try {
      final value = await _storage.read(key: lastRandomKey);
      if (value == null || value.trim().isEmpty) return null;
      return value.trim();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> writeLastRandomBanner(String banner) async {
    try {
      await _storage.write(key: lastRandomKey, value: banner);
    } catch (_) {}
  }
}

/// In-memory [ClassBannerStore] for unit and widget testing.
class MemoryClassBannerStore implements ClassBannerStore {
  Map<String, String> _banners;
  String? _lastRandom;

  MemoryClassBannerStore({
    Map<String, String>? initialBanners,
    String? initialLastRandom,
  }) : _banners = {
         for (final e in (initialBanners ?? const {}).entries)
           e.key.trim().toUpperCase(): e.value.trim(),
       },
       _lastRandom = initialLastRandom;

  @override
  Future<Map<String, String>> readClassBanners() async =>
      Map<String, String>.from(_banners);

  @override
  Future<void> writeClassBanners(Map<String, String> banners) async {
    _banners = Map<String, String>.from(banners);
  }

  @override
  Future<String?> readLastRandomBanner() async => _lastRandom;

  @override
  Future<void> writeLastRandomBanner(String banner) async {
    _lastRandom = banner;
  }
}

/// Coordinates per-class banner resolution, random non-consecutive defaults,
/// and persistence across app restarts.
class ClassBannerManager extends ChangeNotifier {
  static ClassBannerManager _instance = ClassBannerManager();
  static ClassBannerManager get instance => _instance;

  final ClassBannerStore _store;
  final math.Random _random;

  final Map<String, String> _banners = {};
  String? _lastRandomBanner;
  bool _initialized = false;
  Future<void> _persistQueue = Future<void>.value();

  ClassBannerManager({
    ClassBannerStore? store,
    math.Random? random,
  }) : _store = store ?? const SecureClassBannerStore(),
       _random = random ?? math.Random();

  @visibleForTesting
  static void setInstanceForTest(ClassBannerManager manager) {
    _instance = manager;
  }

  @visibleForTesting
  static void resetInstance() {
    _instance = ClassBannerManager();
  }

  String? get lastRandomBanner => _lastRandomBanner;

  Future<void> flushPersistence() => _persistQueue;

  void _enqueuePersist(Future<void> Function() task) {
    _persistQueue = _persistQueue.then((_) async {
      try {
        await task();
      } catch (_) {}
    });
  }

  static String _normalizeCode(String kodeKelas) =>
      kodeKelas.trim().toUpperCase();

  /// Looks up a built-in preset by either asset path or preset ID.
  static ClassBannerPreset? findPreset(String? raw) {
    final trimmed = raw?.trim() ?? '';
    if (trimmed.isEmpty) return null;
    final lower = trimmed.toLowerCase();
    for (final preset in classBannerPresets) {
      if (preset.assetPath.toLowerCase() == lower ||
          preset.id.toLowerCase() == lower) {
        return preset;
      }
    }
    return null;
  }

  /// Normalizes preset IDs into full asset paths while preserving remote URLs.
  static String normalizeBannerValue(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return '';
    final preset = findPreset(trimmed);
    return preset?.assetPath ?? trimmed;
  }

  /// Resolves a remote banner path against [baseUrl] when it is not a preset.
  static Uri? resolveRemoteBannerUri(String? raw, {String? baseUrl}) {
    final trimmed = raw?.trim() ?? '';
    if (trimmed.isEmpty || findPreset(trimmed) != null) return null;
    final lower = trimmed.toLowerCase();
    if (lower.startsWith('http://') || lower.startsWith('https://')) {
      return Uri.tryParse(trimmed);
    }
    final base = baseUrl?.trim() ?? '';
    if (base.isEmpty) return null;
    final baseUri = Uri.tryParse(base);
    if (baseUri == null) return null;
    final normalizedPath = trimmed.startsWith('/') ? trimmed : '/$trimmed';
    return baseUri.resolve(normalizedPath);
  }

  Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;
    final saved = await _store.readClassBanners();
    for (final entry in saved.entries) {
      _banners.putIfAbsent(entry.key, () => normalizeBannerValue(entry.value));
    }
    _lastRandomBanner ??= await _store.readLastRandomBanner();
    notifyListeners();
  }

  String? getSavedBanner(String kodeKelas) {
    final key = _normalizeCode(kodeKelas);
    if (key.isEmpty) return null;
    return _banners[key];
  }

  /// Picks a random built-in banner asset while avoiding consecutive duplicates.
  String pickRandomDefaultBanner({String? excludeBanner}) {
    final normalizedExclude = normalizeBannerValue(
      excludeBanner ?? _lastRandomBanner ?? '',
    );
    final candidates = classBannerPresets
        .where((p) => p.assetPath != normalizedExclude)
        .toList();
    final pool = candidates.isEmpty ? classBannerPresets : candidates;
    final chosen = pool[_random.nextInt(pool.length)];
    _lastRandomBanner = chosen.assetPath;
    _enqueuePersist(() => _store.writeLastRandomBanner(chosen.assetPath));
    return chosen.assetPath;
  }

  /// Resolves a stable banner for [kodeKelas].
  /// - Prefers [backendBanner] if present and syncs it to persistent cache.
  /// - Reuses any previously persisted banner for [kodeKelas].
  /// - Otherwise assigns a random non-consecutive default banner and persists it
  ///   so it never changes across reloads or app restarts.
  String resolveBannerForClass(
    String kodeKelas, {
    String? backendBanner,
    int? fallbackIndex,
  }) {
    final key = _normalizeCode(kodeKelas);
    final normalizedBackend = normalizeBannerValue(backendBanner ?? '');
    if (normalizedBackend.isNotEmpty) {
      if (key.isNotEmpty && _banners[key] != normalizedBackend) {
        _banners[key] = normalizedBackend;
        final snapshot = Map<String, String>.from(_banners);
        _enqueuePersist(() => _store.writeClassBanners(snapshot));
      }
      return normalizedBackend;
    }

    if (key.isNotEmpty) {
      final existing = _banners[key];
      if (existing != null && existing.isNotEmpty) {
        return existing;
      }
      final assigned = pickRandomDefaultBanner();
      _banners[key] = assigned;
      final snapshot = Map<String, String>.from(_banners);
      _enqueuePersist(() => _store.writeClassBanners(snapshot));
      return assigned;
    }

<<<<<<< HEAD
    if (fallbackIndex != null) {
      final idx = fallbackIndex.abs() % classBannerPresets.length;
      return classBannerPresets[idx].assetPath;
    }
    final assigned = pickRandomDefaultBanner();
    _banners['__EMPTY__'] = assigned;
    return assigned;
=======
    final idx = (fallbackIndex ?? 0).abs() % classBannerPresets.length;
    return classBannerPresets[idx].assetPath;
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
  }

  /// Saves a chosen banner strictly for [kodeKelas] and notifies listeners.
  /// Persistence is enqueued asynchronously so UI flows never block on platform
  /// secure-storage channels; callers may await [flushPersistence] if needed.
  Future<void> saveBannerForClass(String kodeKelas, String banner) async {
    final key = _normalizeCode(kodeKelas);
    final normalized = normalizeBannerValue(banner);
    if (key.isEmpty || normalized.isEmpty) return;
    _banners[key] = normalized;
    final snapshot = Map<String, String>.from(_banners);
    _enqueuePersist(() => _store.writeClassBanners(snapshot));
    notifyListeners();
  }
}
