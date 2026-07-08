import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Future<void> saveUser({

    required String uid,
    required String name,
    required String phone,
    required String email,
    required String role,

  }) async {

    await firestore

        .collection("users")

        .doc(uid)

        .set({

      "uid": uid,
      "name": name,
      "phone": phone,
      "email": email,
      "role": role,
      "createdAt": FieldValue.serverTimestamp(),

    });

  }

  Future<DocumentSnapshot> getUser(String uid) async {

    return await firestore

        .collection("users")

        .doc(uid)

        .get();

  }

}