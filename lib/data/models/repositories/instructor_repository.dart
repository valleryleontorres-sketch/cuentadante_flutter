import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/instructor_model.dart';
import 'package:proyecto_guia_4/data/models/instructor_model.dart';

class InstructorRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collection = 'ambientesena_instructor';

  // consultar instructores
  Future<List<InstructorModel>> getAll() async {
    final snapshot = await _firestore.collection(collection).get();
    return snapshot.docs
        .map((doc) => InstructorModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  // adicionar instructor
  Future<void> add(InstructorModel instructor) async {
    await _firestore.collection(collection).add(instructor.toMap());
  }

  // actualizar instructor
  Future<void> update(InstructorModel instructor) async {
    await _firestore
        .collection(collection)
        .doc(instructor.id)
        .update(instructor.toMap());
  }

  // eliminar
  Future<void> delete(String id) async {
    await _firestore.collection(collection).doc(id).delete();
  }
}
