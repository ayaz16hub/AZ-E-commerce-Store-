import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class AuthRepository {

  final AuthService authService = AuthService();
  final FirestoreService firestoreService = FirestoreService();

  Future<UserCredential> login({
    required String email,
    required String password,
  }) {

    return authService.loginUser(
      email: email,
      password: password,
    );

  }


  Future<DocumentSnapshot> getUserData() {

    String uid = authService.getCurrentUser()!.uid;

    return firestoreService.getUser(uid);

  }

  Future<void> logout() async {

    await authService.logoutUser();

  }


  Future<DocumentSnapshot> getUser(String uid) {

    return firestoreService.getUser(uid);

  }

  Future<UserCredential> register({
    required String email,
    required String password,
  }) {
    return authService.registerUser(
      email: email,
      password: password,
    );
  }

  Future<void> saveUser({
    required String uid,
    required String name,
    required String phone,
    required String email,
    required String role,
  }) {

    return firestoreService.saveUser(
      uid: uid,
      name: name,
      phone: phone,
      email: email,
      role: role,
    );

  }

}