import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Labelled text field with the rounded white style used in the auth screens.
class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.label,
    required this.hintText,
    this.icon,
    this.controller,
    this.suffixIcon,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.onChanged,
    this.onFieldSubmitted,
    this.obscureText = false,
    this.maxLength,
    this.enabled = true,
    this.fillColor,
  });

  final String? label;
  final String hintText;
  final IconData? icon;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final bool obscureText;
  final int? maxLength;
  final bool enabled;

  /// Overrides the field background (defaults to the theme's card colour).
  final Color? fillColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyLarge!.color!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (label != null) ...<Widget>[
          Text(
            label!,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
          const SizedBox(height: 8),
        ],
        TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          inputFormatters: inputFormatters,
          onChanged: onChanged,
          onFieldSubmitted: onFieldSubmitted,
          obscureText: obscureText,
          maxLength: maxLength,
          enabled: enabled,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            fillColor: fillColor,
            // The leading icon sits on the start edge (right in RTL), while the
            // optional action (e.g. password visibility) stays on the end edge.
            prefixIcon: icon == null
                ? null
                : Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: 14,
                      end: 4,
                    ),
                    child: Icon(
                      icon,
                      color: theme.textTheme.bodyMedium!.color,
                      size: 20,
                    ),
                  ),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 0,
              minHeight: 24,
            ),
            suffixIcon: suffixIcon,
            suffixIconConstraints: const BoxConstraints(minHeight: 24),
            counterText: maxLength == null ? null : '',
          ),
        ),
      ],
    );
  }
}
