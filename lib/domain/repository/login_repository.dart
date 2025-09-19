import 'package:firebase_auth/firebase_auth.dart';

abstract class LoginRepository {
  Future<UserCredential> signInWithEmail(String email, String password);
  Future<User?> signInWithGoogle();
  Future<UserCredential> signupWithEmail(
    
    String email,
    String password,
    String name,
  );
  Future<void> signOut();
}
