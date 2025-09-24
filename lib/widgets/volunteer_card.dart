import 'package:flutter/material.dart';
import '../models/volunteer.dart';

class VolunteerCard extends StatelessWidget {
  final Volunteer volunteer;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const VolunteerCard({
    Key? key,
    required this.volunteer,
    required this.onTap,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 3,
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.person, color: Colors.white),
          backgroundColor: Colors.teal,
        ),
        title: Text(volunteer.name),
        subtitle: Text('${volunteer.email}\n${volunteer.phone}'),
        isThreeLine: true,
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
        onTap: onTap,
      ),
    );
  }
}
