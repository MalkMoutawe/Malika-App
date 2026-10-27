import 'package:flutter/material.dart';
import 'package:malika/core/m_text.dart';

class AuthHeader extends StatelessWidget {
  AuthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyles = MText();

    return Column(
      children: [
        SizedBox(
          width: 70,
          height: 70,
          child: Image.asset("assets/images/Malika Logo.png"),
        ),
        SizedBox(height: 2),
        Text(
          "𝓜𝓪𝓵𝓲𝓴𝓪",
          style: textStyles.brandWordmark,
        ),
        SizedBox(height: 10),
      ],
    );
  }
}