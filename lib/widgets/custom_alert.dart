import 'package:flutter/material.dart';

enum AlertVariant { info, success, warning, error }

class CustomAlert extends StatelessWidget {
  final String message;
  final AlertVariant variant;
  final IconData? icon;
  final VoidCallback? onClose;

  const CustomAlert({
    super.key,
    required this.message,
    this.variant = AlertVariant.info,
    this.icon,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    IconData? alertIcon;

    switch (variant) {
      case AlertVariant.info:
        backgroundColor = Colors.blue[50]!;
        alertIcon = Icons.info_outline;
        break;
      case AlertVariant.success:
        backgroundColor = Colors.green[50]!;
        alertIcon = Icons.check_circle_outline;
        break;
      case AlertVariant.warning:
        backgroundColor = Colors.orange[50]!;
        alertIcon = Icons.warning_amber_outlined;
        break;
      case AlertVariant.error:
        backgroundColor = Colors.red[50]!;
        alertIcon = Icons.error_outline;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        children: [
          if (icon != null)
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Icon(icon ?? alertIcon, color: Colors.black54),
            ),
          Expanded(child: Text(message)),
          if (onClose != null)
            IconButton(
              icon: const Icon(Icons.close, size: 16),
              onPressed: onClose,
            ),
        ],
      ),
    );
  }
}