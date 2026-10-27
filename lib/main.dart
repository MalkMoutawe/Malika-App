
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:malika/features/authentication/presentation/cubits/auth_cubit.dart';
import 'package:malika/features/authentication/presentation/screens/login.dart';
void main() {
  runApp(
    BlocProvider(
      create: (context) => AuthCubit(),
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
