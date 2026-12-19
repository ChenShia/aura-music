import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/song.dart';
import '../services/audio_engine.dart';

/// 全局应用状态（轻量 ChangeNotifier，无需引入额外状态管理依赖）
class AppState extends ChangeNotifier {
  final AudioEngine engine;
  final List<StreamSubscription> _subs = [];

  AppState(this.engine) {
    _subs.add(engine.currentStream.listen((_) => _safeNotify()));
    _subs.add(engine.stateStream.listen((_) => _safeNotify()));
    _subs.add(engine.positionStream.listen((_) => _safeNotify()));
  }

  void _safeNotify() {
    if (!isDisposed) notifyListeners();
  }

  bool _isDisposed = false;
  bool get isDisposed => _isDisposed;

  Song? get current => engine.current;
  bool get isPlaying => engine.isPlaying;
  Duration get position => engine.position;

  int _tab = 0;
  int get tab => _tab;
  set tab(int v) {
    _tab = v;
    _safeNotify();
  }

  bool _playerExpanded = false;
  bool get playerExpanded => _playerExpanded;
  set playerExpanded(bool v) {
    _playerExpanded = v;
    _safeNotify();
  }

  final Set<String> favorites = {};
  bool isFavorite(String id) => favorites.contains(id);
  void toggleFavorite(String id) {
    if (favorites.contains(id)) {
      favorites.remove(id);
    } else {
      favorites.add(id);
    }
    _safeNotify();
  }

  Future<void> play(Song song) async {
    await engine.play(song);
    _safeNotify();
  }

  void togglePlayPause() {
    engine.togglePlayPause();
    _safeNotify();
  }

  void next() => engine.next();
  void previous() => engine.previous();
  void seek(Duration d) => engine.seek(d);

  @override
  void dispose() {
    _isDisposed = true;
    for (final sub in _subs) {
      sub.cancel();
    }
    engine.dispose();
    super.dispose();
  }
}
