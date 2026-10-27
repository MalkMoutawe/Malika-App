
import 'package:flutter/material.dart';
import 'package:malika/core/m_colors.dart';
import 'package:malika/core/m_text.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isOutlined;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = MColors();
    final styles = MText();

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    );

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: isOutlined
          ? OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                shape: shape,
                side: BorderSide(
                  color: colors.dustyRose,
                ),
              ),
              child: Text(
                text,
                style: styles.button.copyWith(
                  color: colors.inkCharcoal,
                ),
              ),
            )
          : ElevatedButton(
              onPressed: onPressed,
              style: ButtonStyle(
                backgroundColor:
                    WidgetStateProperty.all(
                  const Color(0xFFC58D91),
                ),
                foregroundColor:
                    WidgetStateProperty.all(
                  Colors.white,
                ),
                overlayColor:
                    WidgetStateProperty.all(
                  Colors.transparent,
                ),
                elevation:
                    WidgetStateProperty.all(0),
                shape:
                    WidgetStateProperty.all(shape),
              ),
              child: Text(
                text,
                style: styles.button.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
    );
  }
}
