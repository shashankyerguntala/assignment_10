import 'package:assignment_10/data/data_sources/remote_data_sources.dart';
import 'package:assignment_10/domain/repository/login_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginRepoImpl implements LoginRepository {
  final RemoteDataSources remoteDataSources;

  LoginRepoImpl({required this.remoteDataSources});
  @override
  Future<UserCredential> signInWithEmail(String email, String password) {
    return remoteDataSources.signInWithEmail(email, password);
  }

  @override
  Future<User?> signInWithGoogle() {
    return remoteDataSources.signInWithGoogle();
  }

  @override
  Future<void> signOut() {
    return remoteDataSources.signOut();
  }

  @override
  Future<UserCredential> signupWithEmail(
    String email,
    String password,
    String name,
  ) {
    return remoteDataSources.signUpWithEmail(email, password, name);
  }
}

final loginRepoImplProvider = Provider((ref) {
  final remoteDataSources = ref.read(remoteDataSourcesProvider);
  return LoginRepoImpl(remoteDataSources: remoteDataSources);
});
