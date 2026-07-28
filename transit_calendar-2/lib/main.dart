import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/home_screen.dart';
import 'models/theme_model.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TransitCalendarApp());
}

class TransitCalendarApp extends StatefulWidget {
  const TransitCalendarApp({Key? key}) : super(key: key);

  @override
  State<TransitCalendarApp> createState() => _TransitCalendarAppState();
}

class _TransitCalendarAppState extends State<TransitCalendarApp> {
  late ThemeModel _themeModel;
  bool _isDarkMode = false;
  String _currentTheme = 'transit';

  @override
  void initState() {
    super.initState();
    _themeModel = ThemeModel();
    _loadThemePreferences();
  }

  void _loadThemePreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkMode = prefs.getBool('isDarkMode') ?? false;
      _currentTheme = prefs.getString('currentTheme') ?? 'transit';
    });
  }

  void _toggleDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkMode = !_isDarkMode;
      prefs.setBool('isDarkMode', _isDarkMode);
    });
  }

  void _changeTheme(String theme) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _currentTheme = theme;
      prefs.setString('currentTheme', theme);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Transit Calendar',
      debugShowCheckedModeBanner: false,
      theme: _themeModel.getLightTheme(_currentTheme),
      darkTheme: _themeModel.getDarkTheme(_currentTheme),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: HomeScreen(
        onThemeChanged: _changeTheme,
        onDarkModeToggle: _toggleDarkMode,
        isDarkMode: _isDarkMode,
        currentTheme: _currentTheme,
      ),
    );
  }
}
