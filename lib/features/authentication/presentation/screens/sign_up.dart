import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:malika/core/m_colors.dart';
import 'package:malika/core/m_text.dart';
import 'package:malika/features/authentication/presentation/widgets/auth_header.dart';
import 'package:malika/features/authentication/presentation/widgets/custom_text_field.dart';
import 'package:malika/features/authentication/presentation/widgets/password.dart';
import 'package:malika/features/authentication/presentation/cubits/auth_cubit.dart';
import 'package:malika/features/authentication/presentation/cubits/auth_state.dart';
import 'package:malika/features/authentication/presentation/screens/verify_email.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController nameController =
      TextEditingController();
  final TextEditingController emailController =
      TextEditingController();
  final TextEditingController passwordController =
      TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool agreeToTerms = false;
  bool isNavigatingToVerification = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void openVerifyEmail() {
    final email = emailController.text.trim();

    if (email.isEmpty || !email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid email address'),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VerifyEmailScreen(email: email),
      ),
    );
  }

  void createAccount() {
    final fullName = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;

    if (fullName.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields'),
        ),
      );
      return;
    }

    if (!email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid email address'),
        ),
      );
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Passwords do not match'),
        ),
      );
      return;
    }

    if (!agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please agree to the terms and conditions',
          ),
        ),
      );
      return;
    }

    final names = fullName.split(RegExp(r'\s+'));

    if (names.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter your first and last name',
          ),
        ),
      );
      return;
    }

    context.read<AuthCubit>().register(
          names.first,
          names.sublist(1).join(' '),
          email,
          password,
        );
  }

  @override
  Widget build(BuildContext context) {
    final colors = MColors();
    final styles = MText();

    return Scaffold(
      backgroundColor: colors.canvasBase,
      body: SafeArea(
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is RegisterSuccess &&
                !isNavigatingToVerification) {
              isNavigatingToVerification = true;

              final email = emailController.text.trim();

              if (email.isEmpty || !email.contains('@')) {
                isNavigatingToVerification = false;

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Please enter a valid email address',
                    ),
                  ),
                );
                return;
              }

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => VerifyEmailScreen(
                    email: email,
                  ),
                ),
              ).then((_) {
                isNavigatingToVerification = false;
              });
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
            final isLoading = state is AuthLoading;

            return ListView(
              padding: const EdgeInsets.symmetric(
                horizontal: 25,
                vertical: 25,
              ),
              children: [
                Center(
                  child: AuthHeader(),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Text(
                    'Create Your Account',
                    style: styles.heading.copyWith(
                      fontSize: 24,
                      color: colors.inkCharcoal,
                    ),
                  ),
                ),
                const SizedBox(height: 35),
                CustomTextField(
                  label: 'Full Name',
                  hint: 'Enter Your Name',
                  controller: nameController,
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  label: 'Email Address',
                  hint: 'Enter Your E-mail',
                  controller: emailController,
                ),
                const SizedBox(height: 20),
                PasswordField(
                  label: 'Password',
                  hint: 'Enter Password',
                  controller: passwordController,
                ),
                const SizedBox(height: 20),
                PasswordField(
                  label: 'Confirm Password',
                  hint: 'Confirm Password',
                  controller: confirmPasswordController,
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    Checkbox(
                      value: agreeToTerms,
                      activeColor: colors.dustyRose,
                      onChanged: isLoading
                          ? null
                          : (value) {
                              setState(() {
                                agreeToTerms = value ?? false;
                              });
                            },
                    ),
                    Expanded(
                      child: Text(
                        'I agree to the terms and conditions',
                        style: styles.body.copyWith(
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                SizedBox(
                  height: 55,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : createAccount,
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
                    child: isLoading
                        ? CircularProgressIndicator(
                            color: colors.cardSurface,
                          )
                        : Text(
                            'Create Account',
                            style: styles.button.copyWith(
                              color: colors.cardSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 18),
                Center(
                  child: Text(
                    'Already registered but not verified?',
                    style: styles.body.copyWith(fontSize: 12),
                  ),
                ),
                Center(
                  child: TextButton(
                    onPressed: isLoading ? null : openVerifyEmail,
                    child: Text(
                      'Verify Email',
                      style: styles.body.copyWith(
                        color: colors.dustyRose,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account?',
                      style: styles.body.copyWith(fontSize: 12),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        'Sign In',
                        style: styles.body.copyWith(
                          color: colors.dustyRose,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
              ],
            );
          },
        ),
      ),
    );
  }
}
