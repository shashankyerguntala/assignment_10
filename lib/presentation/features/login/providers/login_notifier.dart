import 'package:assignment_10/domain/usecases/login_usecase.dart';
import 'package:assignment_10/presentation/features/login/providers/login_states.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod/legacy.dart';

class LoginNotifier extends StateNotifier<LoginState> {
  final LoginUsecase loginUsecase;

  LoginNotifier(this.loginUsecase) : super(LoginInitial());

  Future<void> loginWithEmail(String email, String password) async {
    state = LoginLoading();
    try {
      final credential = await loginUsecase.signInWithEmail(email, password);
      state = LoginSuccess(credential.user!);
    } on FirebaseAuthException catch (e) {
      state = LoginFailure(e.message!);
    } catch (e) {
      state = LoginFailure(e.toString());
    }
  }

  Future<void> signUpWithEmail(
    String name,
    String email,
    String password,
  ) async {
    state = LoginLoading();
    try {
      final credential = await loginUsecase.signUpWithEmail(
        email,
        password,
        name,
      );

      state = LoginSuccess(credential.user!);
    } on FirebaseAuthException catch (e) {
      state = LoginFailure(e.message ?? "Signup failed");
    } catch (e) {
      state = LoginFailure(e.toString());
    }
  }

  Future<void> signInWithGoogle() async {
    state = LoginLoading();
    try {
      final user = await loginUsecase.signInWithGoogle();
      if (user != null) {
        state = LoginSuccess(user);
      } else {
        state = LoginFailure("Google sign-in cancelled");
      }
    } catch (e) {
      state = LoginFailure(e.toString());
    }
  }

  void logout() async {
    await loginUsecase.signOut();
    state = LoginInitial();
  }
}

final loginNotifierProvider = StateNotifierProvider<LoginNotifier, LoginState>((
  ref,
) {
  final loginUsecase = ref.read(loginUsecaseProvider);
  return LoginNotifier(loginUsecase);
});
