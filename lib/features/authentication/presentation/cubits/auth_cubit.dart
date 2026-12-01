
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:malika/features/authentication/data/repositories/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this.authRepository) : super(AuthInitial());

  final AuthRepository authRepository;

  String accessToken = '';

  Future<void> login(String email, String password) async {
    emit(AuthLoading());

    try {
      final data = await authRepository.login(email, password);
      accessToken = (data['accessToken'] ?? '').toString();

      if (accessToken.isEmpty) {
        emit(AuthError('Login failed: Access token is missing'));
        return;
      }

      emit(LoginSuccess());
    } catch (e) {
      emit(AuthError(_cleanError(e)));
    }
  }

  Future<void> register(String firstName, String lastName, String email, String password) async {
    emit(AuthLoading());

    try {
      await authRepository.register(firstName, lastName, email, password);
      emit(RegisterSuccess());
    } catch (e) {
      emit(AuthError(_cleanError(e)));
    }
  }

  Future<void> verifyEmail(String email, String otp) async {
    emit(VerifyLoading());

    try {
      await authRepository.verifyEmail(email, otp);
      emit(VerifySuccess());
    } catch (e) {
      emit(AuthError(_cleanError(e)));
    }
  }

  Future<void> resendOtp(String email) async {
    emit(ResendOtpLoading());

    try {
      await authRepository.resendOtp(email);
      emit(ResendOtpSuccess());
    } catch (e) {
      emit(AuthError(_cleanError(e)));
    }
  }

  String _cleanError(Object error) {
    return error.toString().replaceFirst('Exception: ', '');
  }
}
