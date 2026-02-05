import 'package:cloud_firestore/cloud_firestore.dart';

class FireStoreTest {
  static Future<void> guardarDatos() async {
    await FirebaseFirestore.instance.collection('aprendices').add({
      'nombre': 'Pepito Perez',
      'fecha': DateTime.now(),
      'edad': 12,
      'documento': 515354663,
    });
  }
}
