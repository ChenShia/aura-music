import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aura_music/services/audio_engine.dart';
import 'package:aura_music/state/app_state.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  WidgetsFlutterBinding.ensureInitialized();

  test('AppState initializes with no current song', () {
    final state = AppState(AudioEngine());
    expect(state.current, isNull);
    expect(state.isPlaying, isFalse);
    expect(state.tab, 0);
    state.dispose();
  });
}
