import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_profile.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Sign up with email & password
  Future<User?> signUp(String email, String password, String displayName) async {
    final result = await _auth.createUserWithEmailAndPassword(
        email: email, password: password);
    final user = result.user;
    if (user != null) {
      await user.sendEmailVerification();
      // create profile in Firestore
      final profile = UserProfile(
          uid: user.uid,
          email: user.email ?? '',
          displayName: displayName,
          emailVerified: user.emailVerified);
      await _firestore.collection('users').doc(user.uid).set(profile.toMap());
    }
    return user;
  }

  Future<User?> login(String email, String password) async {
    final result = await _auth.signInWithEmailAndPassword(
        email: email, password: password);
    return result.user;
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<bool> isEmailVerified() async {
    final user = _auth.currentUser;
    await user?.reload();
    return user?.emailVerified ?? false;
  }

  User? get currentUser => _auth.currentUser;
}
