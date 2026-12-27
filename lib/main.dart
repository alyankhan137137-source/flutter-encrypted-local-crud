import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'services/hive_service.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set preferred orientations for a better mobile experience
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize encrypted Hive Database
  await HiveService.init();
  
  runApp(const VaultNotesApp());
}

class VaultNotesApp extends StatelessWidget {
  const VaultNotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Premium Deep Blue Palette ($50 App feel)
    const seedColor = Color(0xFF1E3A8A); // Royal Blue

    final textTheme = GoogleFonts.interTextTheme();

    return MaterialApp(
      title: 'Vault Notes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.light,
          surface: const Color(0xFFF8FAFC), // Slate 50 (clean cool white)
          onSurface: const Color(0xFF0F172A), // Slate 900
          primary: const Color(0xFF2563EB), // Blue 600
        ),
        useMaterial3: true,
        textTheme: textTheme,
        appBarTheme: const AppBarTheme(
          scrolledUnderElevation: 0,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.dark,
          surface: const Color(0xFF020617), // Slate 950 (very deep blue/black)
          onSurface: const Color(0xFFF8FAFC),
          surfaceContainerHighest: const Color(0xFF0F172A), // Slate 900 (elevated deep blue)
          primary: const Color(0xFF3B82F6), // Blue 500
        ),
        useMaterial3: true,
        textTheme: textTheme.apply(
          bodyColor: const Color(0xFFF8FAFC),
          displayColor: const Color(0xFFF8FAFC),
        ),
        appBarTheme: const AppBarTheme(
          scrolledUnderElevation: 0,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      ),
      themeMode: ThemeMode.system, // Respects user's system preference
      home: const HomeScreen(),
    );
  }
}