class Usuario {
  final int? id;
  final String nombre;
  final String email;
  final String telefono;

  const Usuario({
    this.id,
    required this.nombre,
    required this.email,
    required this.telefono,
  });

  Usuario copyWith({int? id, String? nombre, String? email, String? telefono}) {
    return Usuario(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      email: email ?? this.email,
      telefono: telefono ?? this.telefono,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'email': email,
      'telefono': telefono,
    };
  }

  factory Usuario.fromMap(Map<String, dynamic> map) {
    return Usuario(
      id: map['id'] as int?,
      nombre: map['nombre'] as String,
      email: map['email'] as String,
      telefono: map['telefono'] as String,
    );
  }
}