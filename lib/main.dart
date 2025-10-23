import 'package:flutter/material.dart';
import 'package:weather_app/screens/home_screen.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatefulWidget {
  const WeatherApp({super.key});

  @override
  State<WeatherApp> createState() => _WeatherAppState();
}

class _WeatherAppState extends State<WeatherApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme(bool isDarkMode) {
    setState(() {
      _themeMode = isDarkMode ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Weather',
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1C1C1E),
        primaryColor: Colors.white,
        fontFamily: 'SF-Pro-Display',
        textTheme: const TextTheme(
          headlineLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.w400),
          bodyMedium: TextStyle(color: Colors.white, fontWeight: FontWeight.w400),
        ),
        iconTheme: const IconThemeData(color: Colors.white, size: 28),
        dialogTheme: const DialogThemeData(
          backgroundColor: Color(0xFF2C2C2E),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontFamily: 'SF-Pro-Display'),
          contentTextStyle: TextStyle(color: Colors.white, fontFamily: 'SF-Pro-Display'),
        ),
        inputDecorationTheme: InputDecorationTheme(
          // Corrigido: Usando withAlpha
          hintStyle: TextStyle(color: Colors.white.withAlpha((255 * 0.5).round())),
          labelStyle: const TextStyle(color: Colors.white),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white.withAlpha((255 * 0.5).round())),
          ),
          focusedBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: Colors.blueAccent),
        ),
      ),
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        primaryColor: Colors.black,
        fontFamily: 'SF-Pro-Display',
        textTheme: const TextTheme(
          headlineLarge: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(color: Colors.black, fontWeight: FontWeight.w400),
          bodyMedium: TextStyle(color: Colors.black, fontWeight: FontWeight.w400),
        ),
        iconTheme: const IconThemeData(color: Colors.black, size: 28),
         dialogTheme: const DialogThemeData(
          backgroundColor: Colors.white,
          titleTextStyle: TextStyle(color: Colors.black, fontSize: 20, fontFamily: 'SF-Pro-Display'),
          contentTextStyle: TextStyle(color: Colors.black, fontFamily: 'SF-Pro-Display'),
        ),
        inputDecorationTheme: InputDecorationTheme(
          hintStyle: TextStyle(color: Colors.black.withAlpha((255 * 0.5).round())),
          labelStyle: const TextStyle(color: Colors.black),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.black.withAlpha((255 * 0.5).round())),
          ),
          focusedBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.black),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: Colors.blue),
        ),
      ),
      themeMode: _themeMode,
      home: WeatherHomePage(toggleTheme: _toggleTheme),
      debugShowCheckedModeBanner: false,
    );
  }
}