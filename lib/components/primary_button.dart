import 'package:flutter/material.dart';
import 'package:menu3d/components/responsive_text.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double desktopVerticalPadding;
  final double tabletVerticalPadding;
  final double mobileVerticalPadding;
  final double desktopHorizontalPadding;
  final double tabletHorizontalPadding;
  final double mobileHorizontalPadding;
  final Color backgroundColor;
  final Color textColor;
  final double borderRadius;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.desktopVerticalPadding = 5,
    this.tabletVerticalPadding = 14,
    this.mobileVerticalPadding = 12,
    this.desktopHorizontalPadding = 40,
    this.tabletHorizontalPadding = 35,
    this.mobileHorizontalPadding = 30,
    this.backgroundColor = const Color(0xFF22C55E),
    this.textColor = Colors.white,
    this.borderRadius = 999,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: EdgeInsets.symmetric(
            vertical: _getResponsiveVerticalPadding(context),
            horizontal: _getResponsiveHorizontalPadding(context),
          ),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(borderRadius),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 15,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ResponsiveText(
            text: text,
            desktopSize: 20,
            tabletSize: 18,
            mobileSize: 16,
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  double _getResponsiveVerticalPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 768) return desktopVerticalPadding;
    if (width > 480) return tabletVerticalPadding;
    return mobileVerticalPadding;
  }

  double _getResponsiveHorizontalPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 768) return desktopHorizontalPadding;
    if (width > 480) return tabletHorizontalPadding;
    return mobileHorizontalPadding;
  }
}
