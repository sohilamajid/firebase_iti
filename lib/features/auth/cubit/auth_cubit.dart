import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_firebase/features/auth/cubit/auth_state.dart';
import 'package:iti_firebase/services/firebase_auth_service.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    try {
      User? user = await FirebaseAuthService.instance.login(email, password);
      emit(AuthSuccess(user: user));
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(e.message ?? 'Failed to sign in'));
    }
  }
}
