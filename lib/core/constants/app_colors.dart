import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF16324F);
  static const secondary = Color(0xFF3B82A0);
  static const success = Color(0xFF16A34A);
  static const danger = Color(0xFFDC2626);
}

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.text,
    required this.muted,
    required this.border,
    required this.accent,
  });

  final Color background;
  final Color surface;
  final Color text;
  final Color muted;
  final Color border;

  final Color accent;

  static const light = AppPalette(
    background: Color(0xFFF5F8FC),
    surface: Color(0xFFFFFFFF),
    text: Color(0xFF1E293B),
    muted: Color(0xFF64748B),
    border: Color(0xFFE2E8F0),
    accent: AppColors.primary,
  );

  static const dark = AppPalette(
    background: Color(0xFF0B1220),
    surface: Color(0xFF141C2E),
    text: Color(0xFFE2E8F0),
    muted: Color(0xFF94A3B8),
    border: Color(0xFF26324A),
    accent: Color(0xFF8DB8E8),
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? text,
    Color? muted,
    Color? border,
    Color? accent,
  }) => AppPalette(
    background: background ?? this.background,
    surface: surface ?? this.surface,
    text: text ?? this.text,
    muted: muted ?? this.muted,
    border: border ?? this.border,
    accent: accent ?? this.accent,
  );

  @override
  AppPalette lerp(AppPalette? other, double t) {
    if (other == null) return this;
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      text: Color.lerp(text, other.text, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      border: Color.lerp(border, other.border, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
    );
  }
}

extension AppPaletteX on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
}
