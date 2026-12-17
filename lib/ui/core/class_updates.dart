import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path_mobile/routes/router.dart' show appHttpClient;

/// Listen only while this class page is visible. Events carry no class data.
mixin ClassUpdates<T extends StatefulWidget> on State<T> {
  String get classCode;
  String get eventsPath => classCode.isEmpty
      ? ''
      : '/kelas/${Uri.encodeComponent(classCode)}/events';
  Duration get refreshDelay => const Duration(milliseconds: 300);
  int? get watchedTask => null;
  Future<void> refreshClass();

  Completer<void>? _stop;
  AppLifecycleListener? _lifecycle;
  Timer? _debounce;
  bool _visible = true;
  bool _current = false;
  bool get refreshBlocked => false;
  bool _refreshing = false;
  bool _pending = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _current = ModalRoute.isCurrentOf(context) ?? true;
    _lifecycle ??= AppLifecycleListener(
      onHide: () {
        _visible = false;
        _disconnect();
      },
      onShow: () {
        _visible = true;
        _syncConnection();
      },
    );
    _syncConnection();
  }

  void _syncConnection() {
    if (!_visible ||
        !_current ||
        eventsPath.isEmpty ||
        !appHttpClient.isAuthenticated) {
      _disconnect();
      return;
    }
    if (_stop != null) return;
    final stop = _stop = Completer<void>();
    _listen(stop);
  }

  void _disconnect() {
    _stop?.complete();
    _stop = null;
    _debounce?.cancel();
    _pending = false;
  }

  void _schedule() {
    if (_debounce?.isActive ?? false) return;
    _debounce = Timer(refreshDelay, () async {
      if (refreshBlocked) {
        _schedule();
        return;
      }
      if (_refreshing) {
        _pending = true;
        return;
      }
      _refreshing = true;
      try {
        await refreshClass();
      } finally {
        _refreshing = false;
        if (_pending && _stop != null) {
          _pending = false;
          _schedule();
        }
      }
    });
  }

  Future<void> _listen(Completer<void> stop) async {
    final token = appHttpClient.token;
    final task = watchedTask;
    final uri = appHttpClient
        .uri(eventsPath)
        .replace(queryParameters: task == null ? null : {'tugas': '$task'});
    Completer<void>? active;
    stop.future.then((_) {
      final request = active;
      if (request != null && !request.isCompleted) request.complete();
    });
    while (!stop.isCompleted && appHttpClient.token == token) {
      final abort = active = Completer<void>();
      void cancel() {
        if (!abort.isCompleted) abort.complete();
      }

      final timeout = Timer(const Duration(seconds: 10), cancel);
      var connected = false;
      try {
        final request = http.AbortableRequest(
          'GET',
          uri,
          abortTrigger: abort.future,
        )..headers['Accept'] = 'text/event-stream';
        final response = await appHttpClient.send(request);
        if ([401, 403].contains(response.statusCode)) return;
        if (response.statusCode == 200 &&
            response.headers['content-type']?.startsWith('text/event-stream') ==
                true) {
          final lines = response.stream
              .timeout(const Duration(seconds: 40))
              .transform(utf8.decoder)
              .transform(const LineSplitter());
          await for (final line in lines) {
            if (stop.isCompleted || token != appHttpClient.token) return;
            if (line.startsWith('data:')) {
              timeout.cancel();
              connected = true;
              _schedule();
            }
          }
        }
      } on Exception {
        // Retry below. The existing page stays usable during a network outage.
      } finally {
        timeout.cancel();
        cancel();
      }
      if (stop.isCompleted || token != appHttpClient.token) return;
      if (!connected) _schedule();
      await Future.any([
        stop.future,
        Future<void>.delayed(Duration(seconds: connected ? 1 : 12)),
      ]);
    }
  }

  @override
  void dispose() {
    _disconnect();
    _lifecycle?.dispose();
    super.dispose();
  }
}
