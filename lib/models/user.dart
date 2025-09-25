// lib/models/volunteer.dart
class Volunteer {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String availability;
  final String userId; // ID del usuario dueño

  Volunteer({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.availability,
    required this.userId,
  });

  // Convertir objeto a mapa (para la BD)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'availability': availability,
      'userId': userId,
    };
  }

  // Crear objeto desde mapa (de la BD)
  factory Volunteer.fromMap(Map<String, dynamic> map) {
    return Volunteer(
      id: map['id'] as String,
      name: map['name'] as String,
      email: map['email'] as String,
      phone: map['phone'] as String,
      availability: map['availability'] as String,
      userId: map['userId'] as String,
    );
  }
}
