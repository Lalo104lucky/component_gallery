import 'package:flutter/material.dart';

enum CardVariant { elevated, outlined, filled }

class CustomCard extends StatelessWidget {

  final Widget child;
  final CardVariant variant;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;

  const CustomCard({
    super.key,
    required this.child,
    this.variant = CardVariant.elevated,
    this.width,
    this.height,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    double elevation;
    double borderWidth = 1.0;

    switch (variant) {
      case CardVariant.elevated:
        backgroundColor = Colors.white;
        elevation = 4.0;
        break;
      case CardVariant.outlined:
        backgroundColor = Colors.white;
        elevation = 0.0;
        break;
      case CardVariant.filled:
        backgroundColor = Colors.grey[200]!;
        elevation = 0.0;
        break;
    }

    return Card(
      color: backgroundColor,
      elevation: elevation,
      shape: RoundedRectangleBorder(
       borderRadius: BorderRadius.circular(8.0),
        side: variant == CardVariant.outlined ? const BorderSide(color: Colors.grey) : BorderSide.none,
      ),
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        width: width,
        height: height,
        padding: padding ?? const EdgeInsets.all(16.0),
        child: child,
      ),
    );

  }
}