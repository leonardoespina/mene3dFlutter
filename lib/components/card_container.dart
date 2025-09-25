import 'package:flutter/material.dart';

class CardContainer extends StatelessWidget {
  final Widget child;
  final double widthFactor;
  final double maxWidth;
  final EdgeInsets margin;
  final EdgeInsets padding;
  final double borderRadius;
  final double opacity;
  final bool removeDarkOpacity;

  const CardContainer({
    super.key,
    required this.child,
    this.widthFactor = 0.9,
    this.maxWidth = 520,
    this.margin = const EdgeInsets.all(20),
    this.padding = const EdgeInsets.all(20),
    this.borderRadius = 16,
    this.opacity = 0.3,
    this.removeDarkOpacity = false,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop =
        screenWidth >
        maxWidth + 40; // Se agrega un margen para que no se vea tan ajustado

    return Container(
      width: isDesktop ? maxWidth : screenWidth * widthFactor,
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        color:
            removeDarkOpacity
                ? Colors.transparent
                : Colors.black.withOpacity(opacity),
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
        boxShadow:
            removeDarkOpacity
                ? []
                : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    blurRadius: 32,
                    offset: const Offset(0, 8),
                  ),
                ],
      ),
      child: child,
    );
  }
}
