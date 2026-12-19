import '../data/mock_data.dart';
import '../models/song.dart';
import 'music_source.dart';

/// 内置演示音源：返回本地示例数据，不访问网络。
class DemoSource extends MusicSource {
  @override
  String get id => 'demo';

  @override
  String get name => '演示音源';

  @override
  String get version => '1.0.0';

  @override
  SourceCapabilities get capabilities => const SourceCapabilities(
        search: true,
        lyric: true,
        login: false,
        syncFavorite: false,
      );

  @override
  Future<List<Song>> search(String keyword, {int page = 1}) async {
    final q = keyword.toLowerCase().trim();
    if (q.isEmpty) return DemoData.songs;
    return DemoData.songs
        .where((s) =>
            s.title.toLowerCase().contains(q) ||
            s.artist.toLowerCase().contains(q) ||
            s.album.toLowerCase().contains(q))
        .toList();
  }

  @override
  Future<String?> getAudioUrl(Song song) async => song.audioUrl;

  @override
  Future<List<LyricLine>> getLyric(Song song) async {
    if (song.lyric == null) return [];
    return parseLrc(song.lyric!);
  }

  @override
  Future<SourceAccount> loginQr(
      {required Function(String url) onQrReady}) async {
    return const SourceAccount(state: AccountState.signedOut);
  }

  @override
  Future<List<Song>> fetchFavorites() async => const [];
}

/// 通用 LRC 解析器（逐行），供各音源复用。
List<LyricLine> parseLrc(String lrc) {
  final lines = <LyricLine>[];
  final reg = RegExp(r'\[(\d{2}):(\d{2})(?:\.(\d{1,3}))?\](.*)');
  for (final raw in lrc.split('\n')) {
    final m = reg.firstMatch(raw.trim());
    if (m == null) continue;
    final min = int.parse(m.group(1)!);
    final sec = int.parse(m.group(2)!);
    final frac = m.group(3) ?? '0';
    final ms = (frac.padRight(3, '0')).substring(0, 3);
    lines.add(LyricLine(
      time: Duration(
        minutes: min,
        seconds: sec,
        milliseconds: int.parse(ms),
      ),
      text: m.group(4)!.trim(),
    ));
  }
  lines.sort((a, b) => a.time.compareTo(b.time));
  return lines;
}
