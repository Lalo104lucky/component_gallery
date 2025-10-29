import 'package:flutter/material.dart';

enum ButtonVariant { primary, secondary, outlined }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonVariant variant;
  final double? width;
  final double? height;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.variant = ButtonVariant.primary,
    this.width,
    this.height = 48,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor, textColor;
    double borderW = 1;
    double elevation = 2;

    switch (variant) {
      case ButtonVariant.primary:
        bgColor = Colors.blue;
        textColor = Colors.white;
        break;
      case ButtonVariant.secondary:
        bgColor = Colors.grey;
        textColor = Colors.black;
        break;
      case ButtonVariant.outlined:
        bgColor = Colors.transparent;
        textColor = Colors.blue;
        borderW = 2;
        elevation = 0;
        break;
    }

    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: textColor,
          elevation: elevation,
          side: BorderSide(
            color: Colors.blue,
            width: variant == ButtonVariant.outlined ? borderW : 0,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(text),
      ),
    );
  }
}
