import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

// Couleurs de MboKa Resto
const Color vertMboka = Color(0xFF1F5E3B);
const Color vertClairMboka = Color(0xFF2E7D52);
const Color orangeMboka = Color(0xFFE8862A);
const Color cremeMboka = Color(0xFFFBF7F0);

/// Thème global de l'application : polices, boutons, champs, snackbars.
ThemeData themeMboka() {
  final base = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: vertMboka,
      primary: vertMboka,
      secondary: orangeMboka,
      surface: cremeMboka,
    ),
    useMaterial3: true,
    fontFamily: GoogleFonts.inter().fontFamily,
  );

  final rayon = BorderRadius.circular(16);

  return base.copyWith(
    scaffoldBackgroundColor: cremeMboka,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: vertMboka,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.bungee(fontSize: 20, color: vertMboka),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: vertMboka,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(56),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: rayon),
        textStyle: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: rayon,
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: rayon,
        borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.06)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: rayon,
        borderSide: const BorderSide(color: vertMboka, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: rayon,
        borderSide: BorderSide(color: Colors.red.shade300),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: rayon,
        borderSide: BorderSide(color: Colors.red.shade400, width: 2),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: vertMboka,
      shape: RoundedRectangleBorder(borderRadius: rayon),
    ),
  );
}

/// Transition douce entre les pages : fondu + léger glissement vers le haut.
Route<T> routeDouce<T>(Widget page) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 450),
    reverseTransitionDuration: const Duration(milliseconds: 350),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final courbe = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: courbe,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.04),
            end: Offset.zero,
          ).animate(courbe),
          child: child,
        ),
      );
    },
  );
}
