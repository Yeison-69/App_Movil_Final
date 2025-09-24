import 'package:flutter/material.dart';
import '../models/volunteer.dart';
import '../services/db_service.dart';
import '../widgets/volunteer_card.dart';
import '../widgets/app_drawer.dart';

class VolunteerListScreen extends StatefulWidget {
  const VolunteerListScreen({Key? key}) : super(key: key);

  @override
  _VolunteerListScreenState createState() => _VolunteerListScreenState();
}

class _VolunteerListScreenState extends State<VolunteerListScreen> {
  List<Volunteer> volunteers = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await DBService.instance.getVolunteers();
    setState(() {
      volunteers = data.map((e) => Volunteer.fromJson(e)).toList();
      loading = false;
    });
  }

  Future<void> _saveVolunteer(Volunteer v, {bool editing = false}) async {
    if (editing) {
      await DBService.instance.updateVolunteer(v.toJson());
    } else {
      await DBService.instance.insertVolunteer(v.toJson());
    }
    await _load();
  }

  Future<void> _deleteVolunteer(Volunteer v) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Eliminar voluntario'),
        content: Text('¿Eliminar a ${v.name}? Esta acción no se puede deshacer.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancelar')),
          TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('Eliminar')),
        ],
      ),
    );
    if (ok == true) {
      await DBService.instance.deleteVolunteer(v.id);
      await _load();
    }
  }

  void _onAdd() async {
    final result = await Navigator.pushNamed(context, '/register');
    if (result != null && result is Volunteer) {
      await _saveVolunteer(result, editing: false);
    }
  }

  void _onEdit(Volunteer v) async {
    final result = await Navigator.pushNamed(context, '/register', arguments: v);
    if (result != null && result is Volunteer) {
      await _saveVolunteer(result, editing: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Voluntarios (${volunteers.length})')),
      drawer: const AppDrawer(currentRoute: '/list'),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : volunteers.isEmpty
              ? const Center(child: Text('No hay voluntarios aún.'))
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView.builder(
                    itemCount: volunteers.length,
                    itemBuilder: (context, index) {
                      final v = volunteers[index];
                      return VolunteerCard(
                        volunteer: v,
                        onTap: () => _onEdit(v),
                        onDelete: () => _deleteVolunteer(v),
                      );
                    },
                  ),
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onAdd,
        child: const Icon(Icons.add),
        tooltip: 'Agregar voluntario',
      ),
    );
  }
}
