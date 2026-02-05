import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:proyecto_guia_4/data/models/elemento_model.dart';

class ElementoRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collection =
      'ambientesena_eleemento'; // Revisa si el nombre es correcto

  // CORRECCIÓN: Elimina esta propiedad incorrecta
  // final get FieldValue => null; // ← ESTO ESTÁ MAL

  //Consultar elementos//
  Future<List<ElementoModel>> getAll() async {
    final snapshot = await _firestore
        .collection(collection)
        .orderBy('Nombre')
        .get();
    return snapshot.docs
        .map((doc) => ElementoModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  //consultar por id//
  Future<ElementoModel?> getBy(String id) async {
    final doc = await _firestore.collection(collection).doc(id).get();
    if (doc.exists) {
      return ElementoModel.fromMap(doc.data()!, doc.id);
    }
    return null;
  }

  //Adicionar Elemento//
  Future<String> add(ElementoModel elemento) async {
    final data = {
      ...elemento.toMap(),
      'createdAt': FieldValue.serverTimestamp(), // ← CORRECTO
      'updatedAt': FieldValue.serverTimestamp(), // ← CORRECTO
    };
    final docRef = await _firestore.collection(collection).add(data);
    return docRef.id;
  }

  //Actualizar Elemento//
  Future<void> update(ElementoModel elemento) async {
    final data = {
      ...elemento.toMap(),
      'updatedAt': FieldValue.serverTimestamp(), // ← CORRECTO
    };
    await _firestore.collection(collection).doc(elemento.id).update(data);
  }

  //Eliminar Elemento//
  Future<void> delete(String id) async {
    await _firestore.collection(collection).doc(id).delete();
  }

  //Eliminar elemento con borrado de la imagen en cloudinary
  Future<String?> deleteAndReturnPublicidad(String id) async {
    final docRef = _firestore.collection(collection).doc(id);
    final snap = await docRef.get();
    if (!snap.exists) {
      return null;
    }
    final data = snap.data()!;
    final publicId = data['Public_id'] as String?;
    await docRef.delete();
    return publicId;
  }
} 