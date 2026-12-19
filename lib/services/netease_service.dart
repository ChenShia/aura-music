import 'package:flutter/foundation.dart';

import '../models/song.dart';
import '../models/source.dart';

/// 网易云音乐服务（接口骨架）。
///
/// 真实能力需要：
///  1. 一个可用的网易云 API 服务（如自建 NeteaseCloudMusicApi，或官方开放平台）；
///  2. 二维码登录的 key/unkey 轮询与 cookie 持久化；
///  3. 用户授权后调用 /user/playlist、/playlist/detail 等接口同步收藏。
///
/// 本类定义清晰契约，不内置硬编码凭证，也不伪造登录成功。
class NeteaseService {
  final String baseUrl;
  NeteaseService({this.baseUrl = 'http://localhost:3000'});

  Future<SourceAccount> getAccount() async =>
      const SourceAccount(state: AccountState.signedOut);

  /// 请求二维码。真实实现：GET /login/qr/key -> /login/qr/create?key=&qrimg=true
  Future<String?> requestQrUrl(void Function(String key) onKey) async {
    debugPrint('[NeteaseService] QR login requires a live Netease API at $baseUrl');
    return null;
  }

  /// 轮询扫码状态。真实实现：GET /login/qr/check?key=
  Future<SourceAccount> pollQr(String key) async =>
      const SourceAccount(state: AccountState.signedOut);

  /// 同步“我喜欢的音乐”。真实实现：/user/playlist -> /playlist/detail -> 歌曲详情
  Future<List<Song>> fetchFavoriteSongs() async => const [];

  Future<void> signOut() async {}
}
