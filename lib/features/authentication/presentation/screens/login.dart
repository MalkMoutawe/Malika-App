
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:malika/core/m_colors.dart';
import 'package:malika/core/m_text.dart';
import 'package:malika/features/authentication/presentation/widgets/auth_header.dart';
import 'package:malika/features/authentication/presentation/widgets/custom_text_field.dart';
import 'package:malika/features/authentication/presentation/widgets/password.dart';
import 'package:malika/features/authentication/presentation/cubits/auth_cubit.dart';
import 'package:malika/features/authentication/presentation/cubits/auth_state.dart';
import 'package:malika/features/authentication/presentation/screens/sign_up.dart';
import 'package:malika/features/category/presentation/screens/categories.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    final colors = MColors();
    final styles = MText();

    return Scaffold(
      backgroundColor: colors.canvasBase,
      body: SafeArea(
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is LoginSuccess) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => Categories(),
                ),
              );
            }

            if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                ),
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: 25,
                vertical: 30,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: AuthHeader(),
                  ),

                  SizedBox(height: 35),

                  Text(
                    'Welcome Back',
                    style: styles.heading.copyWith(
                      color: colors.inkCharcoal,
                    ),
                  ),

                  SizedBox(height: 12),

                  Text(
                    'Sign in to continue your journey',
                    style: styles.body.copyWith(
                      color: colors.slateNeutral,
                    ),
                  ),

                  SizedBox(height: 35),

                  CustomTextField(
                    label: 'Email Address',
                    hint: 'Enter your email',
                    controller: emailController,
                  ),

                  SizedBox(height: 20),

                  PasswordField(
                    label: 'Password',
                    hint: 'Enter your password',
                    controller: passwordController,
                  ),

                  SizedBox(height: 15),

                  Row(
                    children: [
                      Checkbox(
                        value: rememberMe,
                        onChanged: (value) {
                          setState(() {
                            rememberMe = value ?? false;
                          });
                        },
                      ),

                      Text(
                        'Remember Me',
                        style: styles.body,
                      ),

                      Spacer(),

                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'Forgot Password?',
                          style: styles.body.copyWith(
                            color: colors.dustyRose,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 30),

                  SizedBox(
                    height: 55,
                    child: ElevatedButton(
                      onPressed: state is AuthLoading
                          ? null
                          : () {
                              if (emailController.text.trim().isEmpty ||
                                  passwordController.text.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Please enter your email and password',
                                    ),
                                  ),
                                );
                                return;
                              }

                              context.read<AuthCubit>().login(
                                    emailController.text.trim(),
                                    passwordController.text,
                                  );
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colors.dustyRose,
                        foregroundColor: colors.cardSurface,
                        disabledBackgroundColor: colors.dustyRose,
                        disabledForegroundColor: colors.cardSurface,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: state is AuthLoading
                          ? CircularProgressIndicator(
                              color: colors.cardSurface,
                            )
                          : Text(
                              'SIGN IN',
                              style: styles.button.copyWith(
                                color: colors.cardSurface,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),

                  SizedBox(height: 30),

                  Row(
                    children: [
                      Expanded(
                        child: Divider(),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: Text(
                          'OR',
                          style: styles.body.copyWith(
                            color: colors.slateNeutral,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(),
                      ),
                    ],
                  ),

                  SizedBox(height: 25),

                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 17),
                      side: BorderSide(
                        color: colors.mutedTaupe,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Continue with Google',
                      style: styles.body.copyWith(
                        color: colors.inkCharcoal,
                      ),
                    ),
                  ),

                  SizedBox(height: 15),

                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 17),
                      side: BorderSide(
                        color: colors.mutedTaupe,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Continue with Apple',
                      style: styles.body.copyWith(
                        color: colors.inkCharcoal,
                      ),
                    ),
                  ),

                  SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?",
                        style: styles.body,
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignUpScreen(),
                            ),
                          );
                        },
                        child: Text(
                          'Sign Up',
                          style: styles.body.copyWith(
                            color: colors.dustyRose,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
