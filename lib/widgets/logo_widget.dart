import 'package:flutter/material.dart';

class LogoWidget extends StatelessWidget {
  const LogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      mainAxisSize: MainAxisSize.min,

      children: [
        Image.asset(
          isDark
              ? "assets/extremis_logo_dark.png"
              : "assets/extremis_logo_light.png",

          width: 190,
          fit: BoxFit.contain,
        ),

        const SizedBox(height: 12),

        Text(
          "THE EXTREME HELPER",

          style: TextStyle(
            fontSize: 11,
            letterSpacing: 3,
            fontWeight: FontWeight.w600,

            color: isDark ? Colors.grey.shade500 : Colors.grey.shade700,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          "Todo App v1.0.0",

          style: TextStyle(
            fontSize: 12,

            color: isDark ? Colors.grey.shade600 : Colors.grey.shade700,
          ),
        ),
      ],
    );
  }
}
