import 'package:flutter/material.dart';
import 'package:menu3d/components/card_container.dart';
import 'package:menu3d/components/custom_app_bar.dart';
import 'package:menu3d/components/category_scroll_view.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  // Define un punto de quiebre para considerar una pantalla como escritorio/web.
  static const double kDesktopBreakpoint = 768.0;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final bool isDesktop = screenWidth > kDesktopBreakpoint;

    return Scaffold(
      backgroundColor: Colors.transparent,
      // El AppBar es parte del Scaffold solo en móvil. En escritorio, está dentro del CardContainer.
      appBar: isDesktop ? null : const CustomAppBar(),
      // Solo extendemos el cuerpo detrás del AppBar en el layout móvil.
      extendBodyBehindAppBar: !isDesktop,
      // El cuerpo de la pantalla cambia completamente según el tamaño.
      body:
          isDesktop
              ? _buildDesktopLayout(context)
              : _buildMobileLayout(context),
    );
  }

  /// Construye el layout para pantallas grandes (web/escritorio).
  /// Todo el contenido se envuelve en un único CardContainer.
  Widget _buildDesktopLayout(BuildContext context) {
    final List<Category> categories = _getCategories();

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 1.0, horizontal: 24.0),
        child: CardContainer(
          removeDarkOpacity: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CustomAppBar(), // AppBar es el primer elemento dentro de la tarjeta.
              const SizedBox(height: 20),
              CategoryScrollView(categories: categories),
              const SizedBox(height: 20),
              _buildMainContent(), // Contenido principal del visor 3D.
            ],
          ),
        ),
      ),
    );
  }

  /// Construye el layout para pantallas pequeñas (móvil).
  /// Utiliza un AppBar real y un Stack para el contenido.
  Widget _buildMobileLayout(BuildContext context) {
    final List<Category> categories = _getCategories();

    return Stack(
      children: [
        // Posicionamos las categorías debajo del AppBar.
        Positioned(
          top: kToolbarHeight + 40 + 20, // Altura del CustomAppBar + espacio.
          left: 0,
          right: 0,
          child: CategoryScrollView(categories: categories),
        ),
        // Centramos el contenido principal más abajo.
        Center(
          child: Padding(
            padding: const EdgeInsets.only(
              top: kToolbarHeight + 40 + 20 + 100 + 20,
            ),
            child: _buildMainContent(), // Contenido sin CardContainer.
          ),
        ),
      ],
    );
  }

  /// Contenido principal reutilizable (Visor 3D y texto).
  Widget _buildMainContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 300,
          width: double.infinity,
          child: const ModelViewer(
            backgroundColor: Colors.transparent,
            src: 'https://modelviewer.dev/shared-assets/models/Astronaut.glb',
            alt: 'A 3D model of an astronaut',
            ar: true,
            autoRotate: true,
            iosSrc:
                'https://modelviewer.dev/shared-assets/models/Astronaut.usdz',
            disableZoom: true,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Contenido del Menú Principal',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ],
    );
  }

  /// Devuelve la lista de categorías para evitar duplicación de código.
  List<Category> _getCategories() {
    return const [
      Category(name: 'Entradas', icon: Icons.fastfood),
      Category(name: 'Platos Fuertes', icon: Icons.restaurant),
      Category(name: 'Postres', icon: Icons.cake),
      Category(name: 'Bebidas', icon: Icons.local_bar),
      Category(name: 'Especiales', icon: Icons.star),
      Category(name: 'Vegetariano', icon: Icons.eco),
      Category(name: 'Vegano', icon: Icons.spa),
    ];
  }
}
