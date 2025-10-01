import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors - Ultra Luxurious Black Theme
  static const Color primary = Color(0xFF0A0A0A); // Deep black
  static const Color primaryLight = Color(0xFF1C1C1C); // Rich charcoal
  static const Color primaryDark = Color(0xFF000000); // Pure black
  
  // Secondary Colors - Premium Red
  static const Color secondary = Color(0xFFE91E63); // Premium pink-red
  static const Color secondaryLight = Color(0xFFFF4081); // Vibrant pink
  static const Color secondaryDark = Color(0xFFC2185B); // Deep pink-red
  
  // Accent Colors - Luxury Gold
  static const Color accent = Color(0xFFFFC107); // Premium gold
  static const Color accentLight = Color(0xFFFFEB3B); // Bright gold
  static const Color accentDark = Color(0xFFFF8F00); // Deep gold
  
  // Premium Colors - Ultra Luxury
  static const Color luxuryPurple = Color(0xFF9C27B0); // Royal purple
  static const Color luxuryBlue = Color(0xFF2196F3); // Premium blue
  static const Color luxuryTeal = Color(0xFF00BCD4); // Luxury teal
  static const Color luxuryOrange = Color(0xFFFF9800); // Premium orange
  
  // Dettaglio Auto Brand Colors
  static const Color dettaglioRed = Color(0xFFDC2626); // Red from logo
  static const Color dettaglioGold = Color(0xFFD4AF37); // Gold from logo
  static const Color dettaglioDark = Color(0xFF1F2937); // Dark gray
  static const Color dettaglioLight = Color(0xFFF8FAFC); // Light background
  
  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey50 = Color(0xFFF9FAFB);
  static const Color grey100 = Color(0xFFF3F4F6);
  static const Color grey200 = Color(0xFFE5E7EB);
  static const Color grey300 = Color(0xFFD1D5DB);
  static const Color grey400 = Color(0xFF9CA3AF);
  static const Color grey500 = Color(0xFF6B7280);
  static const Color grey600 = Color(0xFF4B5563);
  static const Color grey700 = Color(0xFF374151);
  static const Color grey800 = Color(0xFF1F2937);
  static const Color grey900 = Color(0xFF111827);
  
  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);
  
  // Background Colors - Ultra Luxurious Theme
  static const Color background = Color(0xFF0A0A0A); // Deep black background
  static const Color surface = Color(0xFF1C1C1C); // Rich charcoal surface
  static const Color surfaceVariant = Color(0xFF2A2A2A); // Premium charcoal
  static const Color surfaceElevated = Color(0xFF333333); // Elevated surface
  
  // Text Colors - Ultra Luxurious & Clear Theme
  static const Color textPrimary = Color(0xFFFFFFFF); // Pure white text
  static const Color textSecondary = Color(0xFFF5F5F5); // Ultra bright light gray
  static const Color textTertiary = Color(0xFFE0E0E0); // Bright medium gray
  static const Color textAccent = Color(0xFFFFD700); // Bright gold accent text
  static const Color textHighlight = Color(0xFFFF4081); // Bright pink highlight
  static const Color textSuccess = Color(0xFF4CAF50); // Bright green success
  static const Color textWarning = Color(0xFFFF9800); // Bright orange warning
  static const Color textError = Color(0xFFFF5722); // Bright red error
  
  // Gradient Colors - Ultra Luxurious Professional Theme
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0A0A0A), Color(0xFF1C1C1C), Color(0xFF2A2A2A)],
    stops: [0.0, 0.5, 1.0],
  );
  
  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFE91E63), Color(0xFFFF4081), Color(0xFFFF1744)],
    stops: [0.0, 0.5, 1.0],
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFC107), Color(0xFFFFEB3B), Color(0xFFFFD700)],
    stops: [0.0, 0.5, 1.0],
  );
  
  // Ultra Luxurious Brand Gradients
  static const LinearGradient luxuryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0A0A0A), Color(0xFFE91E63), Color(0xFFFFC107)],
    stops: [0.0, 0.6, 1.0],
  );
  
  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, Color(0xFF0A0A0A), Color(0xFF1C1C1C)],
    stops: [0.0, 0.7, 1.0],
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1C1C1C), Color(0xFF2A2A2A), Color(0xFF333333)],
    stops: [0.0, 0.5, 1.0],
  );
  
  // Premium Professional Gradients
  static const LinearGradient premiumGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF9C27B0), Color(0xFFE91E63), Color(0xFFFFC107)],
    stops: [0.0, 0.5, 1.0],
  );
  
  static const LinearGradient glassGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0x40FFFFFF),
      Color(0x20FFFFFF),
      Color(0x10FFFFFF),
    ],
    stops: [0.0, 0.5, 1.0],
  );
  
  static const LinearGradient neonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF00BCD4), Color(0xFF2196F3), Color(0xFF9C27B0)],
    stops: [0.0, 0.5, 1.0],
  );
  
  // Ultra Smart & Attractive Gradients
  static const LinearGradient smartGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A1A1A), Color(0xFF2D2D2D), Color(0xFF1A1A1A)],
    stops: [0.0, 0.5, 1.0],
  );
  
  static const LinearGradient textGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFFFFF), Color(0xFFFFD700), Color(0xFFFF4081)],
    stops: [0.0, 0.5, 1.0],
  );
  
  static const LinearGradient glowGradient = LinearGradient(
    begin: Alignment.center,
    end: Alignment.center,
    colors: [Color(0x40FF4081), Color(0x20FFD700), Color(0x40FF4081)],
    stops: [0.0, 0.5, 1.0],
  );
}
