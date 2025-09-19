import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:google_sign_in/google_sign_in.dart';

class RemoteDataSources {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;
  final GoogleSignIn googleSignIn = GoogleSignIn.instance;

  Future<UserCredential> signInWithEmail(String email, String password) {
    return auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );
  }

  Future<UserCredential> signUpWithEmail(
    String email,
    String password,
    String name,
  ) async {
    final userCredential = await auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );
    await saveUserToFirestore(userCredential.user!, name: name);
    return userCredential;
  }

  Future<User?> signInWithGoogle({
    String? clientId,
    String? serverClientId,
  }) async {
    try {
      await googleSignIn.initialize();

      final GoogleSignInAccount googleUser = await GoogleSignIn.instance
          .authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );
      await saveUserToFirestore(
        userCredential.user!,
        name: userCredential.user!.displayName,
      );
      return userCredential.user;
    } catch (e) {
      return null;
    }
  }

  Future<void> signOut() async {
    await auth.signOut();
  }

  Future<void> saveUserToFirestore(User user, {String? name}) async {
    final usersCollection = FirebaseFirestore.instance.collection('users');

    final doc = await usersCollection.doc(user.uid).get();
    if (!doc.exists) {
      await usersCollection.doc(user.uid).set({
        "name": name ?? user.displayName,
        "email": user.email,
        "uid": user.uid,
      });
    }
  }
}

final remoteDataSourcesProvider = Provider((ref) => RemoteDataSources());
