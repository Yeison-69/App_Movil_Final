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
  final darkMode = await DBService.instance.loadDarkMode(); // bool
  runApp(MyApp(initialDarkMode: darkMode));
}

class MyApp extends StatefulWidget {
  final bool initialDarkMode;
  const MyApp({Key? key, required this.initialDarkMode}) : super(key: key);

  static _MyAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>();

  @override
  State<MyApp> createState() => _MyAppState();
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
      title: "ONG Voluntarios",
      themeMode: themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          elevation: 2,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
        cardTheme: CardTheme(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 4,
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        primaryColor: Colors.teal,
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (_) => const SplashScreen(),
        '/login': (_) => const LoginScreen(),
        '/home': (ctx) {
          final args = ModalRoute.of(ctx)?.settings.arguments as String?;
          return HomeScreen(currentUserId: args ?? "demo");
        },
        '/list': (ctx) {
          final args = ModalRoute.of(ctx)?.settings.arguments as String?;
          return VolunteerListScreen(currentUserId: args ?? "demo");
        },
        '/register': (ctx) {
          final args = ModalRoute.of(ctx)?.settings.arguments as String?;
          return VolunteerFormScreen(currentUserId: args ?? "demo");
        },
        '/settings': (_) => const SettingsScreen(),
      },
    );
  }
}