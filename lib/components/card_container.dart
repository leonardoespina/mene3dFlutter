import 'package:flutter/material.dart';

class CardContainer extends StatelessWidget {
  final Widget child;
  final double widthFactor;
  final double maxWidth;
  final EdgeInsets margin;
  final EdgeInsets padding;
  final double borderRadius;
  final double opacity;
  final bool
  removeDarkOpacity; // Nuevo parámetro para remover la opacidad oscura

  const CardContainer({
    super.key,
    required this.child,
    this.widthFactor = 0.9,
    this.maxWidth = 520,
    this.margin = const EdgeInsets.all(20),
    this.padding = const EdgeInsets.all(30),
    this.borderRadius = 16,
    this.opacity = 0.3,
    this.removeDarkOpacity =
        false, // Por defecto, la opacidad oscura está activada
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * widthFactor,
      padding: padding,
      decoration: BoxDecoration(
        color:
            removeDarkOpacity
                ? Colors.transparent
                : Colors.black.withOpacity(opacity),
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
        ), // Mantener el borde
        boxShadow:
            removeDarkOpacity
                ? []
                : [
                  // Eliminar la sombra si removeDarkOpacity es true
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
