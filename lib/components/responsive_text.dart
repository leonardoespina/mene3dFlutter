import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ResponsiveText extends StatelessWidget {
  final String text;
  final double desktopSize;
  final double tabletSize;
  final double mobileSize;
  final Color color;
  final FontWeight fontWeight;
  final TextAlign textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final List<Shadow>? shadows;
  final String? fontFamily;

  const ResponsiveText({
    super.key,
    required this.text,
    required this.desktopSize,
    required this.tabletSize,
    required this.mobileSize,
    this.color = Colors.white,
    this.fontWeight = FontWeight.normal,
    this.textAlign = TextAlign.left,
    this.maxLines,
    this.overflow,
    this.shadows,
    this.fontFamily,
  });

  @override
  Widget build(BuildContext context) {
    final double fontSize = _getResponsiveFontSize(context);

    return Text(
      text,
      style:
          fontFamily != null
              ? GoogleFonts.getFont(fontFamily!).copyWith(
                fontSize: fontSize,
                color: color,
                fontWeight: fontWeight,
                shadows: shadows,
              )
              : TextStyle(
                fontSize: fontSize,
                color: color,
                fontWeight: fontWeight,
                shadows: shadows,
              ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  double _getResponsiveFontSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 768) return desktopSize;
    if (width > 480) return tabletSize;
    return mobileSize;
  }
}
