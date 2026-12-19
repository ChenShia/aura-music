# Aura Music

Apple Music 风格「液态玻璃」音乐客户端 —— Flutter 实现，目标平台 Android。

视觉与交互参考开源项目 [Coda](https://github.com/Wow-CaiCai/Coda)（AGPL-3.0），本项目未复制其源码。

## 已实现

- 液态玻璃设计系统：`BackdropFilter` 模糊 + 半透明材质 + 高光描边 + 柔和阴影
- 主界面：推荐（封面流 / 歌单 / 歌曲列表）、搜索、资料库、探索
- 正在播放页：封面取色背景、玻璃控件、进度条、逐行歌词切换
- 悬浮迷你播放条、底部玻璃导航
- 播放引擎：基于 `just_audio`，无真实音频地址时降级为本地计时演示
- 音源抽象层：统一 `MusicSource` 接口 + 音源注册表
- 洛雪音源脚本适配器（扩展点骨架）、网易云服务接口骨架

## 当前状态（重要）

| 能力 | 状态 |
| --- | --- |
| UI / 播放交互 | ✅ 可用 |
| 内置演示音源 | ✅ 本地示例数据 |
| 洛雪音源脚本执行 | ⚠️ 仅接口骨架，需 JS 引擎桥接 |
| 网易云登录 / 收藏同步 | ⚠️ 仅接口骨架，需真实 API 服务 |
| Android APK 构建 | ⚠️ 需本机 Android SDK + JDK 17 |

本项目**不伪造**音源播放、登录成功或收藏同步。扩展点已定义清晰契约，见下文。

## 目录结构

```
lib/
├── main.dart                 # 入口：注册音源、启动 App
├── app.dart                  # 应用外壳：导航 + 迷你播放条
├── models/                   # Song / Playlist / LyricLine / 音源模型
├── data/mock_data.dart       # 演示数据（非真实音源）
├── theme/glass.dart          # 液态玻璃设计系统
├── services/
│   ├── audio_engine.dart     # just_audio 播放引擎
│   └── netease_service.dart  # 网易云接口骨架
├── sources/
│   ├── music_source.dart     # 统一音源接口 + 注册表
│   ├── demo_source.dart      # 内置演示音源（含 LRC 解析）
│   └── lx_script_source.dart # 洛雪音源脚本适配器骨架
├── state/app_state.dart      # 全局状态
├── screens/                  # 各页面
└── widgets/                  # 通用组件
```

## 本地运行

```bash
flutter pub get
flutter run                 # 需连接 Android 设备/模拟器，或 -d chrome 跑 Web
```

静态检查与测试：

```bash
flutter analyze   # No issues found
flutter test      # All tests passed
```

## 接入真实音源

### 洛雪音源

洛雪（lx-music-mobile）音源以 JS 脚本定义，通常导出：

- `getMusicUrl(songInfo, type)` → 播放地址
- `getLyric(songInfo)` → 歌词
- `search(keyword, page, type)` → 搜索结果

`lib/sources/lx_script_source.dart` 已定义映射骨架。要真正执行脚本，需：

1. 内嵌 JS 引擎（如 `flutter_js` / `quickjs`）；
2. 实现网络请求桥接（脚本里的 `http`/`load` 调用）；
3. 处理各音源的签名算法与 Cookie。

### 网易云音乐

`lib/services/netease_service.dart` 已定义契约：

- `requestQrUrl(key)` — 二维码登录
- `pollQr(key)` — 轮询扫码状态
- `fetchFavoriteSongs()` — 同步「我喜欢的音乐」

要真正启用，需：

1. 部署 [NeteaseCloudMusicApi](https://github.com/Binaryify/NeteaseCloudMusicApi) 或使用官方开放平台凭证；
2. 配置 `baseUrl`；
3. 持久化 cookie 并实现上述方法。

## 构建 Android APK

需先安装 **Android SDK** 与 **JDK 17+**（当前环境仅 JDK 11）：

```bash
flutter doctor -v                       # 确认 Android toolchain 通过
flutter build apk --release            # 输出 build/app/outputs/flutter-apk/app-release.apk
```

> 注意：默认 Gradle 9.3.1 需要 JDK 17+。若必须用 JDK 11，可将
> `android/gradle/wrapper/gradle-wrapper.properties` 中的 Gradle 降到 8.x，
> 并同步调整 `android/settings.gradle.kts` 中的 AGP 版本。

## 许可证

本项目代码用于学习 / 演示。Coda 为 AGPL-3.0；本项目仅参考视觉语言，未复制其代码。
