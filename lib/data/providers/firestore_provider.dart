import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreProvider {
  FirebaseFirestore get _db => FirebaseFirestore.instance;

  CollectionReference collection(String path) => _db.collection(path);
}

