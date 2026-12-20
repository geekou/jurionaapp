import 'package:flutter/widgets.dart';
import 'package:prism_ui/prism_ui.dart';

const jurionaNavy = Color(0xFF1E293B);
const jurionaSlate = Color(0xFFF8FAFC);
const jurionaGold = Color(0xFFC8A45D);

final jurionaTheme = ThemeData(
  brightness: Brightness.light,
  colorScheme:
      ColorScheme.fromSeed(
        seedColor: jurionaNavy,
        brightness: Brightness.light,
        style: ColorStyle.soft,
      ).copyWith(
        primary: jurionaNavy,
        onPrimary: const Color(0xFFFFFFFF),
        primaryFixed: jurionaNavy,
        primaryContainer: const Color(0xFFE2E8F0),
        onPrimaryContainer: jurionaNavy,
        secondary: jurionaGold,
        tertiary: jurionaGold,
        surface: jurionaSlate,
        surfaceContainerLowest: const Color(0xFFFFFFFF),
        surfaceContainerLow: const Color(0xFFF1F5F9),
        surfaceContainer: const Color(0xFFEFF2F6),
        onSurface: jurionaNavy,
        onSurfaceVariant: const Color(0xFF64748B),
        outline: const Color(0xFFCBD5E1),
        outlineVariant: const Color(0xFFE2E8F0),
      ),
  scaffoldBackgroundColor: jurionaSlate,
);

final jurionaDarkTheme = ThemeData(
  brightness: Brightness.dark,
  colorScheme:
      ColorScheme.fromSeed(
        seedColor: jurionaNavy,
        brightness: Brightness.dark,
        style: ColorStyle.soft,
      ).copyWith(
        primary: const Color(0xFFE2E8F0),
        secondary: jurionaGold,
        tertiary: jurionaGold,
      ),
);

final jurionaSidebarTheme = jurionaDarkTheme.copyWith(
  colorScheme: jurionaDarkTheme.colorScheme.copyWith(
    primary: jurionaGold,
    surface: jurionaNavy,
    onSurface: jurionaSlate,
    onSurfaceVariant: const Color(0xFFCBD5E1),
  ),
);
