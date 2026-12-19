import 'package:flutter/material.dart';

import 'app.dart';
import 'services/audio_engine.dart';
import 'sources/demo_source.dart';
import 'sources/music_source.dart';
import 'state/app_state.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // 注册音源（后续可在此注册 LxScriptSource / NeteaseSource）
  SourceRegistry.instance.register(DemoSource());
  SourceRegistry.instance.setActive('demo');

  final state = AppState(AudioEngine());
  runApp(AuraApp(state: state));
}
