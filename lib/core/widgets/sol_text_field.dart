import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/colors.dart';

/// Re-creates the `.field` floating-label input with a leading icon and
/// optional password-visibility toggle.
class SolTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final FaIconData icon;
  final bool obscureText;
  final VoidCallback? onToggleObscure;
  final TextInputType keyboardType;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final String? Function(String?)? validator;

  const SolTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    this.obscureText = false,
    this.onToggleObscure,
    this.keyboardType = TextInputType.text,
    this.errorText,
    this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      onChanged: onChanged,
      validator: validator,
      style: const TextStyle(color: AppColors.white, fontSize: 15),
      decoration: InputDecoration(
        labelText: label,
        errorText: errorText,
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 13, top: 15),
          child: FaIcon(icon, size: 16, color: AppColors.white30),
        ),
        suffixIcon: onToggleObscure != null
            ? IconButton(
                icon: FaIcon(
                  obscureText ? FontAwesomeIcons.eye : FontAwesomeIcons.eyeSlash,
                  size: 14,
                  color: AppColors.white30,
                ),
                onPressed: onToggleObscure,
              )
            : null,
      ),
    );
  }
}
