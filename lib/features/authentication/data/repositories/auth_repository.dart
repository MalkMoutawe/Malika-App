
import 'package:malika/features/authentication/data/datasources/auth_remote_data_source.dart';

class AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepository(this.remoteDataSource);

  Future<Map<String, dynamic>> login(String email, String password) {
    return remoteDataSource.login(email, password);
  }

  Future<void> register(String firstName, String lastName, String email, String password) {
    return remoteDataSource.register(firstName, lastName, email, password);
  }

  Future<void> verifyEmail(String email, String otp) {
    return remoteDataSource.verifyEmail(email, otp);
  }

  Future<void> resendOtp(String email) {
    return remoteDataSource.resendOtp(email);
  }
}
