import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:proyecto_guia_4/data/models/cuentadante_model.dart';
import '../models/cuentadante_model.dart';

class CuentadanteRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collection = 'ambientesena_cuentadante';

  // consultar cuentadantes
  Future<List<CuentadanteModel>> getAll() async {
    final snapshot = await _firestore.collection(collection).get();
    return snapshot.docs
        .map((doc) => CuentadanteModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  // agregar o adiccionar  cuentadante
  Future<void> add(CuentadanteModel cuentadante) async {
    await _firestore.collection(collection).add(cuentadante.toMap());
  }

  // actualizar cuentadante
  Future<void> update(CuentadanteModel cuentadante) async {
    await _firestore
        .collection(collection)
        .doc(cuentadante.id)
        .update(cuentadante.toMap());
  }

  // eliminar cuentadante
  Future<void> delete(String id) async {
    await _firestore.collection(collection).doc(id).delete();
  }
}
