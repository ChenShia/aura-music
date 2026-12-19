import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../models/song.dart';
import 'music_source.dart';

/// 洛雪音源脚本适配器（骨架）。
///
/// 洛雪音源（lx-music-mobile）以 JS 脚本定义音源，脚本通常导出：
///   - getMusicUrl(songInfo, type) -> { url } 或 字符串
///   - getLyric(songInfo) -> { lyric, tlyric }
///   - search(keyword, page, type) -> { list: [...] }
///
/// 要在 Flutter 中真正执行脚本，需要内嵌 JS 引擎（如 quickjs / flutter_js），
/// 并处理网络请求桥接与签名算法。本类是清晰的扩展点，不伪造可用实现。
class LxScriptSource extends MusicSource {
  final String scriptName;
  final String scriptId;
  final String scriptVersion;
  final Uint8List? scriptBytes;

  LxScriptSource({
    required this.scriptName,
    required this.scriptId,
    this.scriptVersion = '0.0.0',
    this.scriptBytes,
  });

  @override
  String get id => scriptId;

  @override
  String get name => scriptName;

  @override
  String get version => scriptVersion;

  @override
  SourceCapabilities get capabilities => const SourceCapabilities(
        search: true,
        lyric: true,
        login: false,
        syncFavorite: false,
      );

  @override
  Future<List<Song>> search(String keyword, {int page = 1}) async {
    debugPrint('[LxScriptSource] search not wired to JS engine yet: $keyword');
    return const [];
  }

  @override
  Future<String?> getAudioUrl(Song song) async {
    debugPrint('[LxScriptSource] getAudioUrl not wired yet: ${song.id}');
    return null;
  }

  @override
  Future<List<LyricLine>> getLyric(Song song) async {
    debugPrint('[LxScriptSource] getLyric not wired yet: ${song.id}');
    return const [];
  }

  @override
  Future<SourceAccount> loginQr(
      {required Function(String url) onQrReady}) async {
    return const SourceAccount(state: AccountState.signedOut);
  }

  @override
  Future<List<Song>> fetchFavorites() async => const [];

  /// 从 JSON 文件导入脚本元数据（不执行脚本）。
  static LxScriptSource? fromJson(String raw) {
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      return LxScriptSource(
        scriptId: m['id'] as String? ?? 'lx-custom',
        scriptName: m['name'] as String? ?? '自定义音源',
        scriptVersion: m['version'] as String? ?? '0.0.0',
      );
    } catch (_) {
      return null;
    }
  }
}
