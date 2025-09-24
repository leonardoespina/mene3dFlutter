import 'package:flutter/material.dart';
import 'package:menu3d/components/card_container.dart';
import 'package:menu3d/components/custom_app_bar.dart';
import 'package:menu3d/components/category_scroll_view.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart'; // Importar el nuevo widget

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista estática de categorías
    final List<Category> categories = const [
      Category(name: 'Entradas', icon: Icons.fastfood),
      Category(name: 'Platos Fuertes', icon: Icons.restaurant),
      Category(name: 'Postres', icon: Icons.cake),
      Category(name: 'Bebidas', icon: Icons.local_bar),
      Category(name: 'Especiales', icon: Icons.star),
      Category(name: 'Vegetariano', icon: Icons.eco),
      Category(name: 'Vegano', icon: Icons.spa),
    ];

    return Scaffold(
      appBar:
          const CustomAppBar(), // Usar CustomAppBar como el AppBar del Scaffold
      extendBodyBehindAppBar: true, // Extender el cuerpo detrás del AppBar
      body: Stack(
        children: [
          // Fondo con imagen y overlay
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/steakhouse_bg.jpg'),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(color: Colors.black.withOpacity(0.5)),
          ),
          // CategoryScrollView debajo del AppBar
          Positioned(
            top:
                kToolbarHeight +
                40 +
                20, // Altura del CustomAppBar + un espacio adicional de 20
            left: 0,
            right: 0,
            child: CategoryScrollView(categories: categories),
          ),
          // Contenido principal (CardContainer)
          Center(
            child: Padding(
              padding: const EdgeInsets.only(
                top: kToolbarHeight + 40 + 20 + 100 + 20,
              ), // Ajustar el padding superior para evitar superposición
              child: CardContainer(
                removeDarkOpacity: true, // Pasar el parámetro a true
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      // Envolver ModelViewer en un SizedBox con tamaño definido
                      height: 300, // Altura fija para el ModelViewer
                      width: double.infinity, // Ancho máximo disponible
                      child: const ModelViewer(
                        backgroundColor: Color.fromARGB(0xFF, 0xEE, 0xEE, 0xEE),
                        src:
                            'https://modelviewer.dev/shared-assets/models/Astronaut.glb',
                        alt: 'A 3D model of an astronaut',
                        ar: true,
                        autoRotate: true,
                        iosSrc:
                            'https://modelviewer.dev/shared-assets/models/Astronaut.usdz',
                        disableZoom: true,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Contenido del Menú Principal',
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
