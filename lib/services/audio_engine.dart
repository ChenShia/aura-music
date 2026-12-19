import 'dart:async';

import 'package:just_audio/just_audio.dart';

import '../data/mock_data.dart';
import '../models/song.dart';

/// 播放引擎：封装 just_audio，驱动播放状态与进度。
/// 演示音源没有真实音频地址时，仅做状态模拟（计时器），不伪造网络播放。
class AudioEngine {
  final AudioPlayer _player = AudioPlayer();
  final StreamController<Song> _currentController = StreamController.broadcast();

  Song? _current;
  bool _mockTicking = false;
  Timer? _mockTimer;
  Duration _mockPosition = Duration.zero;

  Song? get current => _current;
  AudioPlayer get player => _player;
  Stream<Song> get currentStream => _currentController.stream;
  Stream<PlayerState> get stateStream => _player.playerStateStream;
  Stream<Duration> get positionStream => _player.positionStream;

  Future<void> play(Song song) async {
    _current = song;
    _currentController.add(song);
    _mockTimer?.cancel();
    _mockPosition = Duration.zero;

    final url = song.audioUrl;
    if (url != null && url.isNotEmpty) {
      try {
        await _player.setUrl(url);
        await _player.play();
        _mockTicking = false;
        return;
      } catch (_) {
        // 音频地址不可用 → 降级为本地计时演示
      }
    }
    _startMockTick();
  }

  void _startMockTick() {
    _mockTicking = true;
    _mockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_player.playing) return;
      _mockPosition += const Duration(seconds: 1);
      if (_current != null && _mockPosition >= _current!.duration) {
        _mockPosition = Duration.zero;
      }
    });
  }

  Duration get position => _mockTicking ? _mockPosition : _player.position;

  void togglePlayPause() {
    if (_mockTicking) {
      if (_player.playing) {
        _player.pause();
      } else {
        // 演示态用 timer 启停
        _mockTicking = !_mockTicking;
        if (!_mockTicking) _mockTimer?.cancel();
      }
      return;
    }
    if (_player.playing) {
      _player.pause();
    } else {
      _player.play();
    }
  }

  bool get isPlaying => _mockTicking || _player.playing;

  void next() {
    if (_current == null) return;
    final i = DemoData.songs.indexWhere((s) => s.id == _current!.id);
    play(DemoData.songs[(i + 1) % DemoData.songs.length]);
  }

  void previous() {
    if (_current == null) return;
    final i = DemoData.songs.indexWhere((s) => s.id == _current!.id);
    play(DemoData.songs[(i - 1 + DemoData.songs.length) % DemoData.songs.length]);
  }

  void seek(Duration position) {
    if (_mockTicking) {
      _mockPosition = position;
    } else {
      _player.seek(position);
    }
  }

  void dispose() {
    _mockTimer?.cancel();
    _currentController.close();
    _player.dispose();
  }
}
