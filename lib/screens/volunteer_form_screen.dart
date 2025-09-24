import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/volunteer.dart';

class VolunteerFormScreen extends StatefulWidget {
  const VolunteerFormScreen({Key? key}) : super(key: key);

  @override
  _VolunteerFormScreenState createState() => _VolunteerFormScreenState();
}

class _VolunteerFormScreenState extends State<VolunteerFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _skillsCtrl = TextEditingController();
  String _availability = 'Fines de semana';
  Volunteer? editing;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arg = ModalRoute.of(context)!.settings.arguments;
    if (arg != null && arg is Volunteer && editing == null) {
      editing = arg;
      _nameCtrl.text = editing!.name;
      _emailCtrl.text = editing!.email;
      _phoneCtrl.text = editing!.phone;
      _skillsCtrl.text = editing!.skills;
      _availability = editing!.availability;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _skillsCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final id = editing?.id ?? const Uuid().v4();
    final v = Volunteer(
      id: id,
      name: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      availability: _availability,
      skills: _skillsCtrl.text.trim(),
      createdAt: editing?.createdAt ?? DateTime.now().toIso8601String(),
    );
    Navigator.pop(context, v);
  }

  String? _validateEmail(String? val) {
    if (val == null || val.trim().isEmpty) return 'Ingrese correo';
    final re = RegExp(r"^[\w\.-]+@[\w\.-]+\.\w+");
    if (!re.hasMatch(val.trim())) return 'Correo inválido';
    return null;
  }

  String? _validateNotEmpty(String? val, String field) {
    if (val == null || val.trim().isEmpty) return 'Ingrese $field';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final editingMode = editing != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(editingMode ? 'Editar voluntario' : 'Registrar voluntario'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Nombre completo'),
                validator: (v) => _validateNotEmpty(v, 'nombre'),
              ),
              TextFormField(
                controller: _emailCtrl,
                decoration: const InputDecoration(labelText: 'Correo electrónico'),
                validator: _validateEmail,
                keyboardType: TextInputType.emailAddress,
              ),
              TextFormField(
                controller: _phoneCtrl,
                decoration: const InputDecoration(labelText: 'Teléfono'),
                validator: (v) => _validateNotEmpty(v, 'teléfono'),
                keyboardType: TextInputType.phone,
              ),
              DropdownButtonFormField<String>(
                value: _availability,
                items: ['Fines de semana', 'Entre semana', 'Full-time']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => _availability = v ?? _availability),
                decoration: const InputDecoration(labelText: 'Disponibilidad'),
              ),
              TextFormField(
                controller: _skillsCtrl,
                decoration: const InputDecoration(labelText: 'Habilidades / Observaciones'),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _submit,
                      child: Text(editingMode ? 'Guardar cambios' : 'Registrar'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
