import 'package:flutter/material.dart';
import '../models/volunteer.dart';
import '../services/db_service.dart';
import 'volunteer_form_screen.dart';

class VolunteerListScreen extends StatefulWidget {
  final String currentUserId;
  const VolunteerListScreen({Key? key, required this.currentUserId})
      : super(key: key);

  @override
  State<VolunteerListScreen> createState() => _VolunteerListScreenState();
}

class _VolunteerListScreenState extends State<VolunteerListScreen> {
  List<Volunteer> volunteers = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadVolunteers();
  }

  Future<void> _loadVolunteers() async {
    final data = await DBService.instance.getVolunteers(widget.currentUserId);
    setState(() {
      volunteers = data;
      loading = false;
    });
  }

  void _addVolunteer() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VolunteerFormScreen(
          currentUserId: widget.currentUserId,
        ),
      ),
    );

    if (result != null && result is Volunteer) {
      await DBService.instance.createVolunteer(result);
      _loadVolunteers();
    }
  }

  void _editVolunteer(Volunteer v) async {
    if (v.userId != widget.currentUserId) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No puedes editar este voluntario")),
      );
      return;
    }

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VolunteerFormScreen(
          currentUserId: widget.currentUserId,
          volunteer: v,
        ),
      ),
    );

    if (result != null && result is Volunteer) {
      await DBService.instance.updateVolunteer(result, widget.currentUserId);
      _loadVolunteers();
    }
  }

  void _deleteVolunteer(Volunteer v) async {
    if (v.userId != widget.currentUserId) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No puedes eliminar este voluntario")),
      );
      return;
    }

    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text("Confirmar"),
        content: Text("¿Seguro que deseas eliminar a ${v.name}?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text("Cancelar")),
          TextButton(onPressed: () => Navigator.pop(c, true), child: const Text("Eliminar")),
        ],
      ),
    );

    if (ok == true) {
      await DBService.instance.deleteVolunteer(v.id, widget.currentUserId);
      _loadVolunteers();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mis Voluntarios")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : volunteers.isEmpty
              ? const Center(child: Text("No tienes voluntarios registrados."))
              : ListView.builder(
                  itemCount: volunteers.length,
                  itemBuilder: (context, index) {
                    final v = volunteers[index];
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.teal.shade100,
                          child: const Icon(Icons.person, color: Colors.teal),
                        ),
                        title: Text(v.name,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        subtitle: Text(
                          "${v.email}\n${v.phone} • ${v.availability}",
                          style: const TextStyle(fontSize: 13),
                        ),
                        isThreeLine: true,
                        onTap: () => _editVolunteer(v),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteVolunteer(v),
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addVolunteer,
        icon: const Icon(Icons.add),
        label: const Text("Agregar"),
      ),
    );
  }
}
