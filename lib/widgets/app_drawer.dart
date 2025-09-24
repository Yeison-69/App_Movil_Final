import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final String currentRoute;

  const AppDrawer({Key? key, required this.currentRoute}) : super(key: key);

  Widget _buildItem(
      {required BuildContext context,
      required IconData icon,
      required String title,
      required String route}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      selected: currentRoute == route,
      onTap: () {
        if (currentRoute != route) {
          Navigator.pushReplacementNamed(context, route);
        } else {
          Navigator.pop(context); // solo cerrar drawer si ya estás en la ruta
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.teal.shade400),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.volunteer_activism, size: 64, color: Colors.white),
                SizedBox(height: 8),
                Text(
                  'ONG Voluntarios',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ],
            ),
          ),
          _buildItem(
              context: context,
              icon: Icons.home,
              title: 'Inicio',
              route: '/home'),
          _buildItem(
              context: context,
              icon: Icons.people,
              title: 'Voluntarios',
              route: '/list'),
          _buildItem(
              context: context,
              icon: Icons.settings,
              title: 'Configuración',
              route: '/settings'),
          const Spacer(),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              '© 2025 ONG Demo',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
