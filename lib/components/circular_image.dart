import 'package:flutter/material.dart';

class CircularImage extends StatelessWidget {
  final String imageUrl;
  final double desktopSize;
  final double tabletSize;
  final double mobileSize;
  final double borderWidth;
  final Color borderColor;
  final VoidCallback? onTap;
  final Widget? errorWidget;

  const CircularImage({
    super.key,
    required this.imageUrl,
    this.desktopSize = 160,
    this.tabletSize = 140,
    this.mobileSize = 120,
    this.borderWidth = 3,
    this.borderColor = Colors.white,
    this.onTap,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    final double size = _getResponsiveSize(context);

    return MouseRegion(
      cursor:
          onTap != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: borderColor.withOpacity(0.4),
              width: borderWidth,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 15,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipOval(child: _buildImage()),
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (imageUrl.startsWith('assets/')) {
      return Image.asset(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder:
            (context, error, stackTrace) =>
                errorWidget ?? _buildDefaultErrorWidget(),
      );
    } else {
      return Image.network(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder:
            (context, error, stackTrace) =>
                errorWidget ?? _buildDefaultErrorWidget(),
      );
    }
  }

  Widget _buildDefaultErrorWidget() {
    return Container(
      color: const Color(0xFF22C55E),
      child: const Icon(Icons.business, color: Colors.white, size: 60),
    );
  }

  double _getResponsiveSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 768) return desktopSize;
    if (width > 480) return tabletSize;
    return mobileSize;
  }
}
