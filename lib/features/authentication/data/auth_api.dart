
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

class AuthApi {
  final String baseUrl = 'https://accessories-eshop.runasp.net';

  static const Duration requestTimeout = Duration(seconds: 20);

  Map<String, String> get headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  String errorMessage(http.Response response) {
    if (response.body.isEmpty) {
      return 'Server error: ${response.statusCode}. Empty response.';
    }

    try {
      final data = jsonDecode(response.body);

      if (data is Map<String, dynamic>) {
        final errors = data['errors'];

        if (errors != null) {
          if (errors is Map) {
            return errors.entries
                .map((entry) {
                  final value = entry.value;
                  if (value is List) {
                    return '${entry.key}: ${value.join(', ')}';
                  }
                  return '${entry.key}: $value';
                })
                .join('\n');
          }

          return errors.toString();
        }

        for (final key in ['detail', 'message', 'title']) {
          final value = data[key];
          if (value != null && value.toString().isNotEmpty) {
            return value.toString();
          }
        }
      }

      return response.body;
    } catch (_) {
      return response.body;
    }
  }

  Future<http.Response> _post(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    final uri = Uri.parse('$baseUrl$endpoint');
    final requestBody = jsonEncode(body);

    print('API REQUEST: POST $uri');
    print('API BODY: $requestBody');

    final response = await http
        .post(
          uri,
          headers: headers,
          body: requestBody,
        )
        .timeout(requestTimeout);

    print('API STATUS: ${response.statusCode}');
    print('API RESPONSE: ${response.body}');

    return response;
  }

  Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    try {
      final response = await _post(
        '/api/auth/login',
        {
          'email': email.trim(),
          'password': password,
        },
      );

      if (response.statusCode != 200) {
        throw Exception(errorMessage(response));
      }

      if (response.body.isEmpty) {
        throw Exception('The server returned an empty login response.');
      }

      final data = jsonDecode(response.body);

      if (data is Map<String, dynamic>) {
        return data;
      }

      throw Exception('Invalid login response from server.');
    } on TimeoutException {
      throw Exception('Login request timed out. Please try again.');
    } on FormatException {
      throw Exception('The server returned an invalid login response.');
    }
  }

  Future<void> register(
    String firstName,
    String lastName,
    String email,
    String password,
  ) async {
    try {
      final response = await _post(
        '/api/auth/register',
        {
          'firstName': firstName.trim(),
          'lastName': lastName.trim(),
          'email': email.trim(),
          'password': password,
        },
      );

      if (response.statusCode != 204) {
        throw Exception(errorMessage(response));
      }
    } on TimeoutException {
      throw Exception('Registration request timed out. Please try again.');
    }
  }

  Future<void> verifyEmail(
    String email,
    String otp,
  ) async {
    try {
      final response = await _post(
        '/api/auth/verify-email',
        {
          'email': email.trim(),
          'otp': otp.trim(),
        },
      );

      if (response.statusCode != 204) {
        throw Exception(errorMessage(response));
      }
    } on TimeoutException {
      throw Exception('Verification request timed out. Please try again.');
    }
  }

  Future<void> resendOtp(String email) async {
    final cleanEmail = email.trim();

    if (cleanEmail.isEmpty || !cleanEmail.contains('@')) {
      throw Exception('Please enter a valid email address.');
    }

    try {
      final response = await _post(
        '/api/auth/resend-otp',
        {
          'email': cleanEmail,
        },
      );

      if (response.statusCode != 200) {
        throw Exception(
          'Resend OTP failed (${response.statusCode}): '
          '${errorMessage(response)}',
        );
      }
    } on TimeoutException {
      throw Exception(
        'Resending the verification code timed out. Please try again.',
      );
    }
  }
}
