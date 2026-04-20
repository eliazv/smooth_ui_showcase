import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(const SmoothUIShowcaseApp());

class SmoothUIShowcaseApp extends StatefulWidget {
  const SmoothUIShowcaseApp({super.key});

  @override
  State<SmoothUIShowcaseApp> createState() => _SmoothUIShowcaseAppState();
}

class _SmoothUIShowcaseAppState extends State<SmoothUIShowcaseApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _setThemeMode(ThemeMode mode) {
    setState(() => _themeMode = mode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'smooth_ui Showcase',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: _themeMode,
      home: HomeScreen(
        onThemeModeChanged: _setThemeMode,
        currentThemeMode: _themeMode,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
