// lib/theme/app_theme.dart

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

// Helper function untuk konversi HSL tetap kita gunakan
Color hsl(double h, double s, double l) {
  return HSLColor.fromAHSL(1.0, h, s / 100, l / 100).toColor();
}

// Langkah 1: Buat ShadColorScheme dengan warna kustom Anda
final myCustomColorScheme = ShadBlueColorScheme.light().copyWith(
  background: hsl(0, 0, 100), // --background
  foreground: hsl(222, 14, 15), // --foreground
  card: hsl(0, 0, 100), // --card
  cardForeground: hsl(222, 14, 15), // --card-foreground
  popover: hsl(0, 0, 100), // --popover
  popoverForeground: hsl(222, 14, 15), // --popover-foreground
  primary: hsl(196, 100, 47), // --primary
  primaryForeground: hsl(210, 40, 98), // --primary-foreground
  secondary: hsl(210, 20, 98), // --secondary
  secondaryForeground: hsl(222, 14, 15), // --secondary-foreground
  muted: hsl(210, 20, 98), // --muted
  mutedForeground: hsl(220, 9, 60), // --muted-foreground
  accent: hsl(210, 20, 98), // --accent
  accentForeground: hsl(222, 14, 15), // --accent-foreground
  destructive: hsl(0, 84, 60), // --destructive
  destructiveForeground: hsl(210, 40, 98), // --destructive-foreground
  border: hsl(214, 32, 91), // --border
  input: hsl(214, 32, 91), // --input
  ring: hsl(196, 100, 47), // --ring
);

// Konversi --radius: 0.75rem ke nilai double. 1rem biasanya ~16px. 0.75 * 16 = 12
const double kBorderRadiusValue = 12.0;

// Langkah 2: Gunakan ColorScheme di atas untuk membuat ShadThemeData
final lendingSystemTheme = ShadThemeData(
  colorScheme: myCustomColorScheme,
  brightness: Brightness.light,
  // Atur radius global untuk semua komponen shadcn
  radius: BorderRadius.circular(kBorderRadiusValue),

  // Anda bisa mengkustomisasi tema komponen spesifik di sini jika perlu,
  // tetapi untuk sekarang, biarkan library yang membuatnya secara otomatis
  // dari colorScheme di atas.
  // Contoh:
  // primaryButtonTheme: ShadButtonTheme(
  //   backgroundColor: Colors.green, // Jika ingin override
  // ),
);
