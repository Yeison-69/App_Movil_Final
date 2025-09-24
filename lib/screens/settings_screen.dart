import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import '../services/db_service.dart';
import '../main.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _dark = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final val = await DBService.instance.loadDarkMode();
    setState(() {
      _dark = val;
      _loading = false;
    });
  }

  Future<void> _toggle(bool v) async {
    setState(() => _dark = v);
    await DBService.instance.saveDarkMode(v);
    MyApp.of(context)?.setThemeMode(v ? ThemeMode.dark : ThemeMode.light);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configuración')),
      drawer: const AppDrawer(currentRoute: '/settings'),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              children: [
                SwitchListTile(
                  title: const Text('Modo oscuro'),
                  value: _dark,
                  onChanged: _toggle,
                ),
                const Divider(),
                const ListTile(
                  leading: Icon(Icons.info),
                  title: Text('Acerca de'),
                  subtitle: Text('App de ejemplo para registro de voluntarios.'),
                ),
              ],
            ),
    );
  }
}
            