import 'package:flutter/material.dart';

class Category {
  final String name;
  final IconData icon;

  const Category({required this.name, required this.icon});
}

class CategoryScrollView extends StatelessWidget {
  final List<Category> categories;

  const CategoryScrollView({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100, // Altura fija para el scroll horizontal de categorías
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: _buildCategoryItem(category),
          );
        },
      ),
    );
  }

  Widget _buildCategoryItem(Category category) {
    return Container(
      constraints: const BoxConstraints(
        minWidth: 80,
        maxWidth: 120,
      ), // Ancho mínimo y máximo para cada ítem
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(
          0.2,
        ), // Fondo semi-transparente oscuro similar al AppBar
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.6),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0), // Añadir padding interno
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(category.icon, color: Colors.white, size: 30),
            const SizedBox(height: 8),
            Flexible(
              // Usar Flexible para el texto
              child: Text(
                category.name,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                textAlign: TextAlign.center,
                overflow:
                    TextOverflow
                        .ellipsis, // Manejar el desbordamiento del texto
                maxLines: 2, // Permitir hasta 2 líneas
              ),
            ),
          ],
        ),
      ),
    );
  }
}
