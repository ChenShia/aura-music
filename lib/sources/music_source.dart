import '../models/song.dart';
import '../models/source.dart';

export '../models/source.dart';

/// 统一音源接口。所有音源（内置演示 / 洛雪脚本 / 网易云）都实现此接口。
abstract class MusicSource {
  String get id;
  String get name;
  String get version;
  SourceCapabilities get capabilities;

  Future<List<Song>> search(String keyword, {int page = 1});
  Future<String?> getAudioUrl(Song song);
  Future<List<LyricLine>> getLyric(Song song);
  Future<SourceAccount> loginQr({required Function(String url) onQrReady});
  Future<List<Song>> fetchFavorites();
}

/// 音源注册表（单例）
class SourceRegistry {
  SourceRegistry._();
  static final instance = SourceRegistry._();

  final Map<String, MusicSource> _sources = {};
  String _activeId = 'demo';

  Map<String, MusicSource> get sources => Map.unmodifiable(_sources);
  MusicSource? get active => _sources[_activeId];

  void register(MusicSource source) => _sources[source.id] = source;

  void setActive(String id) {
    if (_sources.containsKey(id)) _activeId = id;
  }

  String get activeId => _activeId;
}
