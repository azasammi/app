// lib/main.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:appnotis/services/notification_service.dart';
import 'package:appnotis/screens/task_list_screen.dart';
import 'package:appnotis/screens/history_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();
  runApp(const AppNotis());
}

class AppNotis extends StatelessWidget {
  const AppNotis({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AppNotis',
      theme: ThemeData(
        useMaterial3: true,
        // Paleta de colores principal
        colorScheme: const ColorScheme.light(
          primary: Color(0xFFB583D7), // Lila suave y mágico
          secondary: Color(0xFFFFAFCC), // Rosa pastel
          surface: Color(0xFFFFFFFF),   // Tarjetas blancas
          background: Color(0xFFFAEDF0), // Fondo muy tenue, casi blanco-rosado
          onPrimary: Colors.white,      // Texto sobre los botones principales
          onSurface: Color(0xFF4A4A4A), // Texto oscuro para buena lectura
        ),
        
        // Aplicamos la fuente Quicksand a toda la app
        textTheme: GoogleFonts.quicksandTextTheme(
          Theme.of(context).textTheme,
        ).copyWith(
          titleLarge: GoogleFonts.quicksand(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF4A4A4A),
          ),
          bodyMedium: GoogleFonts.quicksand(
            fontWeight: FontWeight.w500,
            color: const Color(0xFF6B6B6B),
          ),
        ),

        // CORRECCIÓN: Usar CardThemeData en lugar de CardTheme
        cardTheme: CardThemeData(
          elevation: 8,
          shadowColor: const Color(0xFFB583D7).withOpacity(0.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          color: Colors.white,
        ),

        // Estilizamos los botones flotantes
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFFFFAFCC),
          foregroundColor: Colors.white,
          elevation: 4,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const TaskListScreen(),
    const HistoryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _screens[_currentIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFFFAFCC).withOpacity(0.4),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.list_alt_rounded),
            selectedIcon: Icon(Icons.list_alt_rounded, color: Color(0xFFB583D7)),
            label: 'Pendientes',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_rounded),
            selectedIcon: Icon(Icons.history_rounded, color: Color(0xFFB583D7)),
            label: 'Historial',
          ),
        ],
      ),
    );
  }
}