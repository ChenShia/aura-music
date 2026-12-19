import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

/// 液态玻璃设计系统
/// 参考 Apple Music / iOS 26 Liquid Glass 的视觉语言：
/// 半透明材质 + 背景模糊 + 高光描边 + 柔和阴影。
class GlassTheme {
  static const double radiusL = 28;
  static const double radiusM = 20;
  static const double radiusS = 14;

  static const Color tint = Color(0xFF0A84FF);
  static const Color pink = Color(0xFFFF2D55);
  static const Color surface = Color(0x14FFFFFF);
  static const Color surfaceStrong = Color(0x26FFFFFF);
  static const Color border = Color(0x33FFFFFF);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xB3FFFFFF);

  static LinearGradient heroGradient(Color seed) => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          seed.withValues(alpha: 0.85),
          seed.withValues(alpha: 0.25),
          Colors.black.withValues(alpha: 0.9),
        ],
      );

  static BoxShadow glow(Color color, {double blur = 30}) => BoxShadow(
        color: color.withValues(alpha: 0.35),
        blurRadius: blur,
        spreadRadius: -8,
      );
}

/// 玻璃容器：模糊背景 + 半透明填充 + 高光描边
class GlassContainer extends StatelessWidget {
  final Widget child;
  final double blur;
  final double radius;
  final Color color;
  final Color borderColor;
  final EdgeInsetsGeometry? padding;
  final BoxConstraints? constraints;
  final double? width;
  final double? height;
  final List<BoxShadow>? shadows;

  const GlassContainer({
    super.key,
    required this.child,
    this.blur = 22,
    this.radius = GlassTheme.radiusM,
    this.color = GlassTheme.surface,
    this.borderColor = GlassTheme.border,
    this.padding,
    this.constraints,
    this.width,
    this.height,
    this.shadows,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          width: width,
          height: height,
          constraints: constraints,
          padding: padding,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: borderColor, width: 0.8),
            boxShadow: shadows ??
                [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.18),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
          ),
          child: child,
        ),
      ),
    );
  }
}

/// 液态玻璃圆形按钮
class GlassCircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final Color? color;
  final bool active;

  const GlassCircleButton({
    super.key,
    required this.icon,
    this.onTap,
    this.size = 48,
    this.color,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: GlassContainer(
        width: size,
        height: size,
        radius: size / 2,
        color: active
            ? GlassTheme.tint.withValues(alpha: 0.35)
            : GlassTheme.surfaceStrong,
        child: Icon(
          icon,
          color: color ?? (active ? Colors.white : GlassTheme.textSecondary),
          size: size * 0.42,
        ),
      ),
    );
  }
}
