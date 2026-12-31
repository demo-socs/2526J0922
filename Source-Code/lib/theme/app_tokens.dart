import 'package:material_ui/material_ui.dart';

/// Shared spacing, radius, color, and layout tokens for consistent WorkTerms UI.
abstract final class AppTokens {
  // Spacing scale
  static const double s4 = 4;
  static const double s8 = 8;
  static const double s10 = 10;
  static const double s12 = 12;
  static const double s16 = 16;
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s28 = 28;

  // Border radii
  static const double r12 = 12;
  static const double r14 = 14;
  static const double r16 = 16;
  static const double r18 = 18;
  static const double r22 = 22;
  static const double pill = 999;

  // Max width for comfortable reading on large phones / foldables / tablets
  static const double maxContentWidth = 640;

  // Brand & semantic colors
  static const Color brand = Color(0xFF0F6B78);
  static const Color brandDeep = Color(0xFF0A4952);
  static const Color accent = Color(0xFFD96B4B);
  static const Color success = Color(0xFF237A57);
  static const Color warning = Color(0xFFB4690E);
  static const Color info = Color(0xFF4F55C2);

  // Horizontal screen padding scaled smoothly for compact vs. standard mobile widths.
  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < 360) return s12;
    if (width > maxContentWidth) return s24;
    return s16;
  }
}

/// Centers content cleanly on wider screens while filling standard Android mobile widths.
class ResponsiveContent extends StatelessWidget {
  const ResponsiveContent({
    super.key,
    required this.child,
    this.maxWidth = AppTokens.maxContentWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
