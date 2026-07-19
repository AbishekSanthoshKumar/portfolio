import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_portfolio/scroll_shell.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Abishek Santhosh Kumar • Software Engineer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFD700), // Professional Gold
          brightness: Brightness.dark,
          surface: const Color(0xFF0A0A0A), // Deep Charcoal
        ),
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
        
        // High-standard Typography
        textTheme: GoogleFonts.montserratTextTheme(ThemeData.dark().textTheme).copyWith(
          displayLarge: GoogleFonts.montserrat(
            fontSize: 56,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: -1.5,
          ),
          headlineMedium: GoogleFonts.montserrat(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: const Color(0xFFFAFAFA),
          ),
          bodyLarge: GoogleFonts.inter(
            fontSize: 18,
            color: const Color(0xFFE0E0E0),
            height: 1.6,
          ),
          bodyMedium: GoogleFonts.inter(
            fontSize: 16,
            color: const Color(0xFFB0B0B0),
            height: 1.6,
          ),
        ),
        
        // Polished Button Styles
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFFFFD700),
            foregroundColor: Colors.black,
            textStyle: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.1),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
      home: const ScrollShell(),
    );
  }
}
