import 'package:flutter/material.dart';
import 'package:menu3d/components/responsive_text.dart';

class WarningBanner extends StatelessWidget {
  final String message;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final String icon;

  const WarningBanner({
    super.key,
    required this.message,
    this.backgroundColor = const Color(0x33FFC107),
    this.borderColor = const Color(0x80FFC107),
    this.textColor = const Color(0xFFFFC107),
    this.icon = '⚠️',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor),
      ),
      child: ResponsiveText(
        text: '$icon $message',
        desktopSize: 16,
        tabletSize: 14,
        mobileSize: 12,
        color: textColor,
        fontWeight: FontWeight.w500,
        textAlign: TextAlign.center,
      ),
    );
  }
}
