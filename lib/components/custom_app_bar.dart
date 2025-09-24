import 'dart:ui';
import 'package:flutter/material.dart';

class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
  final double height;

  const CustomAppBar({super.key, this.height = kToolbarHeight + 20});

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();

  @override
  Size get preferredSize => Size.fromHeight(height);
}

class _CustomAppBarState extends State<CustomAppBar> {
  bool _isSearching = false;

  // Construye la AppBar en su estado normal
  Widget _buildDefaultAppBar(BuildContext context) {
    return Row(
      children: [
        // NUEVO: Botón para ir atrás
        _buildPillButton(
          icon: Icons.arrow_back,
          onPressed: () {
            // Acción para ir atrás, usualmente Navigator.pop(context)
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
        const SizedBox(width: 8),
        _buildPillButton(
          icon: Icons.menu,
          onPressed: () {
            // Acción del menú, usualmente Scaffold.of(context).openDrawer()
          },
        ),
        const Spacer(), // Ocupa el espacio central
        _buildPillButton(
          icon: Icons.search,
          onPressed: () {
            setState(() {
              _isSearching = true;
            });
          },
        ),
        const SizedBox(width: 8),
        // NUEVO: Botón de carrito de compras
        _buildPillButton(
          icon: Icons.shopping_cart_outlined,
          onPressed: () {
            // TODO: Acción para ver el carrito
          },
        ),
        const SizedBox(width: 8),
        _buildPillButton(
          icon: Icons.person_outline,
          onPressed: () {
            // TODO: Acción de perfil
          },
        ),
      ],
    );
  }

  // Construye la AppBar cuando se activa la búsqueda
  Widget _buildSearchAppBar(BuildContext context) {
    return Row(
      children: [
        _buildPillButton(
          icon: Icons.arrow_back,
          onPressed: () {
            setState(() {
              _isSearching = false;
            });
            FocusScope.of(context).unfocus();
          },
        ),
        const SizedBox(width: 16),
        Expanded(
          child: TextField(
            autofocus: true,
            decoration: InputDecoration(
              hintText: "Buscar plato...",
              hintStyle: const TextStyle(color: Colors.white70),
              filled: true,
              fillColor: Colors.white.withOpacity(0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 0,
                horizontal: 16,
              ),
            ),
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: widget.preferredSize,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: AppBar(
            backgroundColor: Colors.black.withOpacity(0.2),
            elevation: 0,
            toolbarHeight: widget.height,
            titleSpacing: 0,
            title: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Padding(
                key: ValueKey<bool>(_isSearching),
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child:
                    _isSearching
                        ? _buildSearchAppBar(context)
                        : _buildDefaultAppBar(context),
              ),
            ),
            automaticallyImplyLeading: false,
          ),
        ),
      ),
    );
  }

  Widget _buildPillButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        onPressed: onPressed,
      ),
    );
  }
}
