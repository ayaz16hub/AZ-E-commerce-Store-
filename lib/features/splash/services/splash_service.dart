import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SplashService {

  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<String?> getUserRole() async {

    User? user = auth.currentUser;

    if (user == null) {
      return null;
    }

    DocumentSnapshot document = await firestore
        .collection("users")
        .doc(user.uid)
        .get();

    if (!document.exists) {
      return null;
    }

    return document["role"];
  }

}