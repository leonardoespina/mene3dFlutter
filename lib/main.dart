import 'dart:ui'; // Importado para PointerDeviceKind
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:menu3d/components/card_container.dart';
import 'package:menu3d/components/circular_image.dart';
import 'package:menu3d/components/primary_button.dart';
import 'package:menu3d/components/responsive_text.dart';
//import 'package:menu3d/components/warning_banner.dart';
import 'package:menu3d/screens/main_menu_screen.dart';

void main() {
  runApp(const MyApp());
}

final GoRouter _router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const WelcomeScreen();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'main_menu',
          pageBuilder: (context, state) {
            return CustomTransitionPage(
              key: state.pageKey,
              child: const MainMenuScreen(),
              transitionsBuilder: (
                context,
                animation,
                secondaryAnimation,
                child,
              ) {
                return FadeTransition(
                  opacity: CurveTween(
                    curve: Curves.easeInOutCirc,
                  ).animate(animation),
                  child: child,
                );
              },
            );
          },
        ),
      ],
    ),
  ],
);

class MyCustomScrollBehavior extends MaterialScrollBehavior {
  // Sobrescribe el método para incluir el arrastre con mouse.
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
  };
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Welcome Screen',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      scrollBehavior: MyCustomScrollBehavior(), // Aplicado el scroll behavior
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
      // BUILDER PARA EL FONDO GLOBAL
      builder: (context, child) {
        return Stack(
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
            // El contenido de la app (las rutas) se renderiza aquí
            child!,
          ],
        );
      },
    );
  }
}

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool _isLoading = true;
  bool _hasError = false;
  final String _errorMessage = "Usando datos de demostración";

  final Map<String, String> _empresaData = {
    'nombre': 'Restaurante La Buena Mesa Internacional',
    'rif': 'J-123456789',
    'direccion': 'Av. Principal, Centro Comercial XYZ, Local #5',
    'telefono': '+58 412-1234567',
    'imagen': 'assets/default-logo.png',
  };

  @override
  void initState() {
    super.initState();
    _simulateDataLoading();
  }

  void _simulateDataLoading() async {
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _isLoading = false;
      _hasError = true;
    });
  }

  void _enterMenu() {
    context.go('/main_menu');
  }

  void _enterLogin() {
    print('Navegar al login');
  }

  @override
  Widget build(BuildContext context) {
    // Se elimina el Stack y el Container de fondo de aquí.
    // El Scaffold ahora es transparente para mostrar el fondo global.
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: _isLoading ? _buildLoadingState() : _buildMainContent(),
      ),
    );
  }

  Widget _buildLoadingState() {
    return CardContainer(
      opacity: 0.5,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 40,
            height: 40,
            child: CircularProgressIndicator(
              strokeWidth: 4,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          const SizedBox(height: 20),
          ResponsiveText(
            text: 'Cargando información...',
            desktopSize: 16,
            tabletSize: 16,
            mobileSize: 14,
            color: Colors.white,
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms);
  }

  Widget _buildMainContent() {
    return SingleChildScrollView(
      child: CardContainer(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Advertencia de datos de demostración
            const SizedBox(height: 10),

            // Título principal
            ResponsiveText(
              text: _empresaData['nombre']!,
              desktopSize: 42,
              tabletSize: 32,
              mobileSize: 28,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              fontFamily: 'Dancing Script',
              shadows: const [
                Shadow(
                  blurRadius: 4,
                  color: Colors.black,
                  offset: Offset(2, 2),
                ),
              ],
            ),

            const SizedBox(height: 5),

            // RIF
            ResponsiveText(
              text: 'Rif: ${_empresaData['rif']!}',
              desktopSize: 15,
              tabletSize: 16,
              mobileSize: 14,
              color: Colors.white.withOpacity(0.9),
              fontWeight: FontWeight.w500,
            ),

            const SizedBox(height: 15),

            // Subtítulo "Bienvenidos"
            ResponsiveText(
              text: 'Bienvenidos',
              desktopSize: 15,
              tabletSize: 24,
              mobileSize: 20,
              color: Colors.white.withOpacity(0.95),
              fontWeight: FontWeight.w600,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 25),

            // Imagen circular
            CircularImage(
              imageUrl: 'assets/images/logo.jpg',
              desktopSize: 160,
              tabletSize: 140,
              mobileSize: 120,
            ).animate().scale(delay: 400.ms),

            const SizedBox(height: 25),

            // Mensaje "Gracias por tu visita"
            ResponsiveText(
              text: 'Gracias por tu visita',
              desktopSize: 15,
              tabletSize: 20,
              mobileSize: 18,
              color: Colors.white.withOpacity(0.95),
              fontWeight: FontWeight.w600,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 25),

            // Botón Entrar
            PrimaryButton(
              text: 'Entrar',
              onPressed: _enterMenu,
            ).animate().scale(delay: 600.ms),

            const SizedBox(height: 15),

            // Enlace de registro
            _buildRegisterLink(),

            const SizedBox(height: 15),

            // Enlace de login
            _buildLoginLink(),

            const SizedBox(height: 30),

            // Footer
            _buildFooter(),
          ],
        ),
      ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.2, end: 0),
    );
  }

  Widget _buildRegisterLink() {
    return RichText(
      text: TextSpan(
        style: GoogleFonts.roboto(
          color: Colors.white.withOpacity(0.95),
          fontSize: _getResponsiveFontSize(18, 16, 14),
          fontWeight: FontWeight.w500,
        ),
        children: [
          const TextSpan(text: '¿No tienes cuenta? '),
          WidgetSpan(
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => print('Navegar al registro'),
                child: Text(
                  'Regístrate ahora',
                  style: GoogleFonts.roboto(
                    color: const Color(0xFF93C5FD),
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildLoginLink() {
    return RichText(
      text: TextSpan(
        style: GoogleFonts.roboto(
          color: Colors.white.withOpacity(0.95),
          fontSize: _getResponsiveFontSize(18, 16, 14),
          fontWeight: FontWeight.w500,
        ),
        children: [
          const TextSpan(text: 'Login '),
          WidgetSpan(
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: _enterLogin,
                child: Text(
                  'Accede Ahora',
                  style: GoogleFonts.roboto(
                    color: const Color(0xFF93C5FD),
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.only(top: 20),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.white.withOpacity(0.3))),
      ),
      child: Column(
        children: [
          ResponsiveText(
            text: _empresaData['direccion']!,
            desktopSize: 16,
            tabletSize: 14,
            mobileSize: 12,
            color: Colors.white.withOpacity(0.9),
            fontWeight: FontWeight.w500,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          ResponsiveText(
            text: 'Teléfono: ${_empresaData['telefono']!}',
            desktopSize: 16,
            tabletSize: 14,
            mobileSize: 12,
            color: Colors.white.withOpacity(0.9),
            fontWeight: FontWeight.w500,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  double _getResponsiveFontSize(double desktop, double tablet, double mobile) {
    final width = MediaQuery.of(context).size.width;
    if (width > 768) return desktop;
    if (width > 480) return tablet;
    return mobile;
  }
}
