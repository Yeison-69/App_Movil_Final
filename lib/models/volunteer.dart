import 'dart:convert';

class Volunteer {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String availability; // ej: Fines de semana, Entre semana, Full-time
  final String skills;
  final String createdAt;

  Volunteer({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.availability,
    required this.skills,
    required this.createdAt,
  });

  // ====== JSON / MAP conversion ======

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'availability': availability,
      'skills': skills,
      'createdAt': createdAt,
    };
  }

  factory Volunteer.fromJson(Map<String, dynamic> json) {
    return Volunteer(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      availability: json['availability'] as String,
      skills: json['skills'] as String,
      createdAt: json['createdAt'] as String,
    );
  }

  // ====== Lista desde JSON (para API simulada o almacenamiento en local) ======
  static List<Volunteer> listFromJson(String jsonString) {
    final data = json.decode(jsonString) as List<dynamic>;
    return data.map((e) => Volunteer.fromJson(e as Map<String, dynamic>)).toList();
  }

  static String listToJson(List<Volunteer> list) {
    final data = list.map((e) => e.toJson()).toList();
    return json.encode(data);
  }
}
