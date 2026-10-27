import 'package:flutter/material.dart';
import 'package:malika/core/m_colors.dart';
import 'package:malika/core/m_text.dart';


class CustomTextField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;

  CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
  });

  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = MColors();
    final styles = MText();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: styles.body.copyWith(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          validator: validator,
          style: styles.body,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: styles.body.copyWith(
              color: colors.slateNeutral,
              fontSize: 13,
            ),
            prefixIcon: prefixIcon,
            prefixIconColor: colors.slateNeutral,
            suffixIcon: suffixIcon,
            suffixIconColor: colors.slateNeutral,
            filled: true,
            fillColor: colors.cardSurface,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 16,
            ),
            border: _border(colors.mutedTaupe),
            enabledBorder: _border(colors.mutedTaupe),
            focusedBorder: _border(colors.dustyRose),
            errorStyle: styles.body.copyWith(
              fontSize: 12,
              color: colors.dustyRose,
            ),
          ),
        ),
      ],
    );
  }
}