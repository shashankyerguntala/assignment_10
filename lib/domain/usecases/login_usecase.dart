import 'package:assignment_10/data/repository_impl/login_repo_impl.dart';
import 'package:assignment_10/domain/repository/login_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginUsecase {
  final LoginRepository loginRepository;

  LoginUsecase({required this.loginRepository});
  Future<UserCredential> signInWithEmail(String email, String password) {
    return loginRepository.signInWithEmail(email, password);
  }

  Future<UserCredential> signUpWithEmail(
    String email,
    String password,
    String name,
  ) {
    return loginRepository.signupWithEmail(email, password, name);
  }

  Future<User?> signInWithGoogle() {
    return loginRepository.signInWithGoogle();
  }

  Future<void> signOut() {
    return loginRepository.signOut();
  }
}

final loginUsecaseProvider = Provider((ref) {
  final loginRepository = ref.read(loginRepoImplProvider);
  return LoginUsecase(loginRepository: loginRepository);
});
