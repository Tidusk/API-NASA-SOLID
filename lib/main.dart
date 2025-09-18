import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/src/features/apod/presentation/apod_screen.dart';
import 'package:myapp/src/features/apod/data/nasa_service.dart';
import 'package:myapp/src/features/apod/presentation/apod_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ApodProvider(NasaService()),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const MaterialColor primarySeedColor = Colors.deepPurple;

    final TextTheme appTextTheme = TextTheme(
      displayLarge: GoogleFonts.oswald(
        fontSize: 57,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: GoogleFonts.roboto(fontSize: 22, fontWeight: FontWeight.w500),
      bodyMedium: GoogleFonts.openSans(fontSize: 14),
      headlineMedium: GoogleFonts.oswald(
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ), // Adicionado para títulos maiores
      bodyLarge: GoogleFonts.openSans(fontSize: 16),
      bodySmall: GoogleFonts.openSans(fontSize: 12),
    );

    final ThemeData lightTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primarySeedColor,
        brightness: Brightness.light,
      ),
      textTheme: appTextTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: primarySeedColor,
        foregroundColor: Colors.white,
        titleTextStyle: appTextTheme.headlineMedium!.copyWith(
          color: Colors.white,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: primarySeedColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: appTextTheme.titleLarge,
        ),
      ),
      // Configuração para o DatePicker Theme
      datePickerTheme: DatePickerThemeData(
        backgroundColor: Colors.white,
        headerBackgroundColor: primarySeedColor,
        headerForegroundColor: Colors.white,
        weekdayStyle: appTextTheme.bodyMedium,
        dayForegroundColor: WidgetStateProperty.all(Colors.black),
        todayForegroundColor: WidgetStateProperty.all(primarySeedColor),
        // Outras propriedades para personalizar ainda mais o DatePicker
      ),
    );

    final ThemeData darkTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primarySeedColor,
        brightness: Brightness.dark,
      ),
      textTheme: appTextTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.grey[900],
        foregroundColor: Colors.white,
        titleTextStyle: appTextTheme.headlineMedium!.copyWith(
          color: Colors.white,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.black,
          backgroundColor: primarySeedColor.shade200,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: appTextTheme.titleLarge,
        ),
      ),
      // Configuração para o DatePicker Theme
      datePickerTheme: DatePickerThemeData(
        backgroundColor: Colors.grey[800],
        headerBackgroundColor: Colors.grey[900],
        headerForegroundColor: Colors.white,
        weekdayStyle: appTextTheme.bodyMedium!.copyWith(color: Colors.white70),
        dayForegroundColor: WidgetStateProperty.all(Colors.white),
        todayForegroundColor: WidgetStateProperty.all(
          primarySeedColor.shade200,
        ),
        // Outras propriedades para personalizar ainda mais o DatePicker
      ),
    );

    return MaterialApp(
      title: 'NASA APOD',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.system,
      home: const ApodScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
