
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:malika/features/authentication/data/auth_api.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  final AuthApi authApi = AuthApi();

  String accessToken = '';

  Future<void> login(String email, String password) async {
    emit(AuthLoading());

    try {
      final data = await authApi.login(email, password);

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

  Future<void> register(
    String firstName,
    String lastName,
    String email,
    String password,
  ) async {
    emit(AuthLoading());

    try {
      await authApi.register(
        firstName,
        lastName,
        email,
        password,
      );

      emit(RegisterSuccess());
    } catch (e) {
      emit(AuthError(_cleanError(e)));
    }
  }

  Future<void> verifyEmail(String email, String otp) async {
    emit(VerifyLoading());

    try {
      await authApi.verifyEmail(email, otp);
      emit(VerifySuccess());
    } catch (e) {
      emit(AuthError(_cleanError(e)));
    }
  }

  Future<void> resendOtp(String email) async {
    emit(ResendOtpLoading());

    try {
      await authApi.resendOtp(email);
      emit(ResendOtpSuccess());
    } catch (e) {
      emit(AuthError(_cleanError(e)));
    }
  }

  String _cleanError(Object error) {
    return error.toString().replaceFirst('Exception: ', '');
  }
}
