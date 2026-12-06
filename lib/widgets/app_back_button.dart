import 'package:flutter/material.dart';

/// Circular back button. The icon mirrors automatically in RTL layouts.
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, required this.onPressed, this.size = 44});

  final VoidCallback onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: theme.cardColor,
      shape: CircleBorder(side: BorderSide(color: theme.dividerColor)),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: theme.textTheme.bodyLarge!.color,
            size: size * 0.38,
          ),
        ),
      ),
    );
  }
}
