import 'package:flutter/material.dart';

import '../theme/glass.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF08080C),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: GlassTheme.heroGradient(Colors.indigo.shade700),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _topBar(context),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      const SizedBox(height: 16),
                      const _SectionTitle('音源'),
                      _SourceCard(
                        title: '内置演示音源',
                        subtitle: '本地示例数据 · 已启用',
                        icon: Icons.music_note_rounded,
                        enabled: true,
                        onTap: () {},
                      ),
                      _SourceCard(
                        title: '洛雪音源脚本',
                        subtitle: '需 JS 引擎桥接 · 扩展点已预留',
                        icon: Icons.code_rounded,
                        enabled: false,
                        onTap: () => _showTodo(context, '洛雪音源',
                            '需引入 quickjs/flutter_js 并实现网络桥接与签名算法。'),
                      ),
                      const SizedBox(height: 16),
                      const _SectionTitle('账号与同步'),
                      _SourceCard(
                        title: '网易云音乐',
                        subtitle: '二维码登录 / 收藏同步 · 需真实 API 服务',
                        icon: Icons.cloud_rounded,
                        enabled: false,
                        onTap: () => _showTodo(
                          context,
                          '网易云音乐',
                          'NeteaseService 已定义 requestQrUrl / pollQr / fetchFavoriteSongs 契约。'
                          '需部署 NeteaseCloudMusicApi 或使用官方开放平台凭证。',
                        ),
                      ),
                      const SizedBox(height: 16),
                      const _SectionTitle('关于'),
                      GlassContainer(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Aura Music',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'Apple Music 风格液态玻璃 UI · Flutter 实现\n'
                              '视觉与交互参考开源项目 Coda（AGPL-3.0），'
                              '本项目未复制其源码。',
                              style: TextStyle(
                                color: GlassTheme.textSecondary,
                                fontSize: 12,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _topBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          GlassCircleButton(
            icon: Icons.close_rounded,
            onTap: () => Navigator.of(context).pop(),
          ),
          const SizedBox(width: 12),
          const Text(
            '设置',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  void _showTodo(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1C1C22),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        content: Text(
          message,
          style: const TextStyle(color: GlassTheme.textSecondary, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('知道了'),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10, top: 6),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
}

class _SourceCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  const _SourceCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: onTap,
        child: GlassContainer(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, color: enabled ? Colors.greenAccent : GlassTheme.textSecondary),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: GlassTheme.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: GlassTheme.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}
