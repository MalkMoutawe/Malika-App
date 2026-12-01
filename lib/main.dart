
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:malika/features/authentication/data/auth_api.dart';
import 'package:malika/features/authentication/data/datasources/auth_remote_data_source.dart';
import 'package:malika/features/authentication/data/repositories/auth_repository.dart';
import 'package:malika/features/authentication/presentation/cubits/auth_cubit.dart';
import 'package:malika/features/authentication/presentation/screens/login.dart';

void main() {
  final authApi = AuthApi();
  final remoteDataSource = AuthRemoteDataSource(authApi);
  final authRepository = AuthRepository(remoteDataSource);

  runApp(
    BlocProvider(
      create: (context) => AuthCubit(authRepository),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
