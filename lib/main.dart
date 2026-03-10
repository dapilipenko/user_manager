import 'package:flutter/material.dart';
import 'screens/list_screen.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Менеджер користувачів',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: AppColors.purple,
          onPrimary: Colors.white,
          primaryContainer: AppColors.purpleLight,
          onPrimaryContainer: AppColors.darkNavy,
          secondary: AppColors.orange,
          onSecondary: Colors.white,
          secondaryContainer: AppColors.orangeLight,
          onSecondaryContainer: AppColors.darkNavy,
          tertiary: AppColors.crimson,
          onTertiary: Colors.white,
          tertiaryContainer: AppColors.crimsonLight,
          onTertiaryContainer: AppColors.darkNavy,
          error: AppColors.crimson,
          onError: Colors.white,
          surface: Colors.white,
          onSurface: AppColors.darkNavy,
          outline: AppColors.purple.withValues(alpha: 0.3),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F3F7),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.darkNavy,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: AppColors.orange,
          foregroundColor: Colors.white,
          elevation: 4,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.purple,
            foregroundColor: Colors.white,
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          color: Colors.white,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: AppColors.purple.withValues(alpha: 0.3),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: AppColors.purple.withValues(alpha: 0.3),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.purple, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.crimson),
          ),
          prefixIconColor: AppColors.purple,
          labelStyle: TextStyle(
            color: AppColors.darkNavy.withValues(alpha: 0.7),
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        dividerTheme: DividerThemeData(
          color: AppColors.purple.withValues(alpha: 0.15),
        ),
      ),
      home: const ListScreen(),
    );
  }
}
