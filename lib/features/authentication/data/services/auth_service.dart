import 'package:firebase_auth/firebase_auth.dart';

class AuthService {

  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Register
  Future<UserCredential> registerUser({
    required String email,
    required String password,
  }) async {

    return await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );

  }

  // Login
  Future<UserCredential> loginUser({
    required String email,
    required String password,
  }) async {

    return await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );

  }

  Future<void> logoutUser() async {

    await _auth.signOut();

  }


  User? getCurrentUser() {

    return _auth.currentUser;

  }


  Future<void> resetPassword({
    required String email,
  }) async {

    await _auth.sendPasswordResetEmail(
      email: email.trim(),
    );

  }

}