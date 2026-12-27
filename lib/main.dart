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
    // Ultra-premium minimalist monochrome palette
    const seedColor = Color(0xFF171717); // Almost black

    final textTheme = GoogleFonts.interTextTheme();

    return MaterialApp(
      title: 'Vault Notes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.light,
          surface: const Color(0xFFFAFAFA), // Crisp off-white
          onSurface: const Color(0xFF171717),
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
          surface: const Color(0xFF0A0A0A), // Deepest black
          onSurface: const Color(0xFFFAFAFA),
          surfaceContainerHighest: const Color(0xFF171717), // Slightly elevated
        ),
        useMaterial3: true,
        textTheme: textTheme.apply(
          bodyColor: const Color(0xFFFAFAFA),
          displayColor: const Color(0xFFFAFAFA),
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