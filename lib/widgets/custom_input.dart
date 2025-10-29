import 'package:flutter/material.dart';

enum InputVariant { standard, outlined, filled }

class CustomInput extends StatelessWidget {
  final String hintText;
  final InputVariant variant;
  final IconData? prefixIcon;
  final bool obscureText;
  final TextEditingController? controller;

  const CustomInput({
    super.key,
    required this.hintText,
    this.variant = InputVariant.standard,
    this.prefixIcon,
    this.obscureText = false,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border;
    Color fillColor = Colors.transparent;

    switch (variant) {
      case InputVariant.standard:
        border = const OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.zero,
        );
        break;
      case InputVariant.outlined:
        border = const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
        );
        break;
      case InputVariant.filled:
        border = const OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
        );
        fillColor = Colors.grey[200]!;
        break;
    }

    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        filled: variant == InputVariant.filled,
        fillColor: fillColor,
        border: border,
        focusedBorder: border.copyWith(borderSide: const BorderSide(color: Colors.blue)),
      ),
    );
  }
}