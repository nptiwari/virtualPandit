class AppSpacing {
  AppSpacing._();

  static const double unit = 8.0;

  static const double xs = unit * 0.5;   // 4
  static const double sm = unit;          // 8
  static const double md = unit * 2;      // 16
  static const double lg = unit * 3;      // 24
  static const double xl = unit * 4;      // 32
  static const double xxl = unit * 5;     // 40
  static const double xxxl = unit * 8;    // 64

  // Section padding (per design system)
  static const double sectionPadding = unit * 5; // 40

  // Screen horizontal margin
  static const double screenMargin = unit * 2.5; // 20
}

// Radius constants live in app_radius.dart
