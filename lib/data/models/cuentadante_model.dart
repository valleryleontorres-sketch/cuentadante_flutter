import 'package:cloud_firestore/cloud_firestore.dart';

class CuentadanteModel {
  final String id;
  final String observacion;
  final DateTime fechaAsignacion;
  final String elementoId;
  final String instructorId;

  CuentadanteModel({
    required this.id,
    required this.observacion,
    required this.fechaAsignacion,
    required this.elementoId,
    required this.instructorId,
  });

  factory CuentadanteModel.fromMap(Map<String, dynamic> map, String id) {
    return CuentadanteModel(
      id: id,
      observacion: map['oObservacion'] ?? '',
      fechaAsignacion: (map['fFechaAsignacion'] as Timestamp).toDate(),
      elementoId: map['ElementoId'] ?? '',
      instructorId: map['InstructorId'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'Observacion': observacion,
      'FechaAsignacion': fechaAsignacion,
      'ElementoId': elementoId,
      'InstructorId': instructorId,
    };
  }
}
