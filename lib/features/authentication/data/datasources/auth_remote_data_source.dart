
import 'package:malika/features/authentication/data/auth_api.dart';

class AuthRemoteDataSource {
  final AuthApi authApi;

  AuthRemoteDataSource(this.authApi);

  Future<Map<String, dynamic>> login(String email, String password) {
    return authApi.login(email, password);
  }

  Future<void> register(
    String firstName,
    String lastName,
    String email,
    String password,
  ) {
    return authApi.register(firstName, lastName, email, password);
  }

  Future<void> verifyEmail(String email, String otp) {
    return authApi.verifyEmail(email, otp);
  }

  Future<void> resendOtp(String email) {
    return authApi.resendOtp(email);
  }
}
