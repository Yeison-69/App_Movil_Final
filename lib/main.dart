import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/volunteer_list_screen.dart';
import 'screens/volunteer_form_screen.dart';
import 'screens/settings_screen.dart';
import 'services/db_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Cargar preferencia de modo oscuro desde SQLite
  final dark = await DBService.instance.loadDarkMode();

  runApp(MyApp(initialDarkMode: dark));
}

class MyApp extends StatefulWidget {
  final bool initialDarkMode;
  const MyApp({Key? key, required this.initialDarkMode}) : super(key: key);

  static _MyAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>();

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late ThemeMode themeMode;

  @override
  void initState() {
    super.initState();
    themeMode = widget.initialDarkMode ? ThemeMode.dark : ThemeMode.light;
  }

  void setThemeMode(ThemeMode mode) {
    setState(() => themeMode = mode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ONG Voluntarios',
      themeMode: themeMode,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        primarySwatch: Colors.teal,
        brightness: Brightness.dark,
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (c) => const SplashScreen(),
        '/login': (c) => const LoginScreen(),
        '/home': (c) => const HomeScreen(),
        '/list': (c) => const VolunteerListScreen(),
        '/register': (c) => const VolunteerFormScreen(),
        '/settings': (c) => const SettingsScreen(),
      },
    );
  }
}
