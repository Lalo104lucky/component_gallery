import 'package:flutter/material.dart';

enum ProgressVariant { linear, circular, custom }

class CustomProgress extends StatelessWidget {
  final ProgressVariant variant;
  final double? value;
  final Color? color;
  final Color? backgroundColor;

  const CustomProgress({
    super.key,
    required this.variant,
    this.value,
    this.color,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    switch (variant) {
      case ProgressVariant.linear:
        return LinearProgressIndicator(
          value: value,
          color: color ?? Colors.blue,
          backgroundColor: backgroundColor ?? Colors.grey[300],
        );
      case ProgressVariant.circular:
        return SizedBox(
          width: 50,
          height: 50,
          child: CircularProgressIndicator(
            value: value,
            color: color ?? Colors.blue,
            backgroundColor: backgroundColor ?? Colors.grey[300],
          ),
        );
      case ProgressVariant.custom:
        return Container(
          width: 100,
          height: 20,
          decoration: BoxDecoration(
            color: backgroundColor ?? Colors.grey[300],
            borderRadius: BorderRadius.circular(10),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: value ?? 0.0,
            child: Container(
              decoration: BoxDecoration(
                color: color ?? Colors.green,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        );
    }
  }
}