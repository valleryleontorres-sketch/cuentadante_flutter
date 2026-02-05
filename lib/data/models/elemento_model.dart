import 'package:equatable/equatable.dart';

class ElementoModel extends Equatable {
  final String id;
  final String nombre;
  final String tipo;
  final String observacion;
  final String? foto;
  final String ambienteId;
  final String? publicId;

  const ElementoModel({
    required this.id,
    required this.nombre,
    required this.tipo,
    required this.observacion,
    required this.foto,
    required this.ambienteId,
    required this.publicId,
  });

  ElementoModel copyWith({
    String? id,
    String? nombre,
    String? tipo,
    String? observacion,
    String? foto,
    String? ambienteId,
    String? publicId,
  }) {
    return ElementoModel(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      tipo: tipo ?? this.tipo,
      observacion: observacion ?? this.observacion,
      foto: foto ?? this.foto,
      ambienteId: ambienteId ?? this.ambienteId,
      publicId: publicId ?? this.publicId,
    );
  }

  factory ElementoModel.fromMap(Map<String, dynamic> map, String id) {
    return ElementoModel(
      id: id,
      nombre: map['Nombre'],
      tipo: map['Tipo'],
      observacion: map['Observacion'],
      foto: map['Foto'],
      ambienteId: map['AmbienteId'],
      publicId: map['PublicId'],
    );
  }

  @override
  List<Object?> get props => [
    id,
    nombre,
    tipo,
    observacion,
    foto,
    ambienteId,
    publicId,
  ];

  @override
  String toString() {
    return 'ElementoModel(id: $id, nombre: $nombre, tipo: $tipo, observacion: $observacion, foto: $foto, ambienteId: $ambienteId, publicId: $publicId)';
  }

  toMap() {}
} 