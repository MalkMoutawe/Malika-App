
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:malika/core/m_colors.dart';
import 'package:malika/features/authentication/presentation/cubits/auth_cubit.dart';
import 'package:malika/features/authentication/presentation/cubits/auth_state.dart';
import 'package:malika/features/authentication/presentation/screens/login.dart';

class VerifyEmailScreen extends StatefulWidget {
  final String email;

  const VerifyEmailScreen({
    super.key,
    required this.email,
  });

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  static const int otpLength = 6;

  final List<TextEditingController> controllers =
      List.generate(otpLength, (_) => TextEditingController());

  final List<FocusNode> focusNodes =
      List.generate(otpLength, (_) => FocusNode());

  String get otp =>
      controllers.map((controller) => controller.text).join();

  bool get isOtpComplete =>
      controllers.every((controller) => controller.text.isNotEmpty);

  @override
  void dispose() {
    for (final controller in controllers) {
      controller.dispose();
    }

    for (final node in focusNodes) {
      node.dispose();
    }

    super.dispose();
  }

  void onOtpChanged(String value, int index) {
    if (value.length > 1) {
      final digits = value.replaceAll(RegExp(r'[^0-9]'), '');

      for (final controller in controllers) {
        controller.clear();
      }

      for (int i = 0; i < digits.length && i < otpLength; i++) {
        controllers[i].text = digits[i];
      }

      if (digits.isNotEmpty) {
        final nextIndex =
            digits.length >= otpLength ? otpLength - 1 : digits.length;
        focusNodes[nextIndex].requestFocus();
      }

      setState(() {});
      return;
    }

    if (value.isNotEmpty && index < otpLength - 1) {
      focusNodes[index + 1].requestFocus();
    } else if (value.isNotEmpty) {
      focusNodes[index].unfocus();
    }

    setState(() {});
  }

  Future<void> verifyCode() async {
    if (!isOtpComplete) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter the 6-digit verification code.'),
        ),
      );
      return;
    }

    FocusScope.of(context).unfocus();

    await context.read<AuthCubit>().verifyEmail(
          widget.email.trim(),
          otp,
        );
  }

  Future<void> resendCode() async {
    FocusScope.of(context).unfocus();

    await context.read<AuthCubit>().resendOtp(widget.email.trim());
  }

  @override
  Widget build(BuildContext context) {
    final colors = MColors();

    return Scaffold(
      backgroundColor: colors.canvasBase,
      body: SafeArea(
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is VerifySuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Email verified successfully!'),
                ),
              );

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => LoginScreen(),
                ),
                (route) => false,
              );
            } else if (state is ResendOtpSuccess) {
              for (final controller in controllers) {
                controller.clear();
              }

              focusNodes.first.requestFocus();

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Verification code requested.'),
                ),
              );

              setState(() {});
            } else if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            final isVerifying = state is VerifyLoading;
            final isResending = state is ResendOtpLoading;
            final isLoading = isVerifying || isResending;

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 32,
              ),
              child: Column(
                children: [
                  const SizedBox(height: 30),

                  Container(
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(
                      color: colors.dustyRose.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Icon(
                      Icons.mark_email_read_outlined,
                      size: 38,
                      color: colors.dustyRose,
                    ),
                  ),

                  const SizedBox(height: 28),

                  Text(
                    'Verify Your Email',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: colors.inkCharcoal,
                    ),
                  ),

                  const SizedBox(height: 14),

                  Text(
                    'We sent a verification code to:',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: colors.slateNeutral,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    widget.email,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: colors.inkCharcoal,
                    ),
                  ),

                  const SizedBox(height: 36),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      otpLength,
                      (index) => SizedBox(
                        width: 44,
                        height: 56,
                        child: TextField(
                          controller: controllers[index],
                          focusNode: focusNodes[index],
                          enabled: !isLoading,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          maxLength: 1,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(1),
                          ],
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: colors.inkCharcoal,
                          ),
                          decoration: InputDecoration(
                            counterText: '',
                            filled: true,
                            fillColor: colors.cardSurface,
                            contentPadding:
                                const EdgeInsets.symmetric(vertical: 14),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: colors.mutedTaupe,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: colors.mutedTaupe,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: colors.dustyRose,
                                width: 2,
                              ),
                            ),
                          ),
                          onChanged: (value) => onOtpChanged(value, index),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : verifyCode,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colors.dustyRose,
                        foregroundColor: colors.cardSurface,
                        disabledBackgroundColor: colors.dustyRose,
                        disabledForegroundColor: colors.cardSurface,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: isVerifying
                          ? SizedBox(
                              width: 23,
                              height: 23,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: colors.cardSurface,
                              ),
                            )
                          : const Text(
                              'Verify & Continue',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Didn't receive the code?",
                        style: TextStyle(
                          color: colors.slateNeutral,
                          fontSize: 13,
                        ),
                      ),
                      TextButton(
                        onPressed: isLoading ? null : resendCode,
                        child: isResending
                            ? SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: colors.dustyRose,
                                ),
                              )
                            : Text(
                                'Resend Code',
                                style: TextStyle(
                                  color: colors.dustyRose,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  TextButton(
                    onPressed: isLoading ? null : () => Navigator.pop(context),
                    child: Text(
                      'Back',
                      style: TextStyle(color: colors.slateNeutral),
                    ),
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
