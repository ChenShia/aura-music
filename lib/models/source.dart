import 'song.dart';

/// 音源账号状态（未登录 / 已登录）
enum AccountState { signedOut, signedIn }

/// 音源账号信息
class SourceAccount {
  final AccountState state;
  final String? nickname;
  final String? avatarUrl;
  final String? userId;

  const SourceAccount({
    this.state = AccountState.signedOut,
    this.nickname,
    this.avatarUrl,
    this.userId,
  });

  bool get isSignedIn => state == AccountState.signedIn;
}

/// 音源能力声明
class SourceCapabilities {
  final bool search;
  final bool lyric;
  final bool login;
  final bool syncFavorite;

  const SourceCapabilities({
    this.search = true,
    this.lyric = true,
    this.login = false,
    this.syncFavorite = false,
  });
}

/// 搜索结果聚合
class SearchResult {
  final List<Song> songs;
  final List<Playlist> playlists;

  const SearchResult({this.songs = const [], this.playlists = const []});
}
