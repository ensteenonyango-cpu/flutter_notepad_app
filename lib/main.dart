import 'package:flutter/material.dart';
import "package:shared_preferences/shared_preferences.dart";
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;
  double _fontSize = 16.0;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        _themeMode = (prefs.getString('themeMode') ?? 'system') == 'dark'
            ? ThemeMode.dark
            : ThemeMode.light;
        _fontSize = prefs.getDouble('fontSize') ?? 16.0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Notepad',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        textTheme: ThemeData.light().textTheme.apply(fontSizeFactor: _fontSize / 16.0),
        useMaterial3: true,
      ),
      darkTheme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange, brightness: Brightness.dark),
        textTheme: ThemeData.dark().textTheme.apply(fontSizeFactor: _fontSize / 16.0),
      ),
      themeMode: _themeMode,
      home: HomeScreen(onSettingsChanged: _loadSettings),
      debugShowCheckedModeBanner: false,
    );
  }
}
