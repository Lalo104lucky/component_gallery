import 'package:flutter/material.dart';

enum ChipVariant { defaultChip, outlined, colored }

class CustomChip extends StatelessWidget {
  final String label;
  final ChipVariant variant;
  final VoidCallback? onDeleted;
  final bool selected;

  const CustomChip({
    super.key,
    required this.label,
    this.variant = ChipVariant.defaultChip,
    this.onDeleted,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    BorderSide? border;

    switch (variant) {
      case ChipVariant.defaultChip:
        backgroundColor = selected ? Colors.blue[100]! : Colors.grey[300]!;
        textColor = selected ? Colors.blue[900]! : Colors.black;
        break;
      case ChipVariant.outlined:
        backgroundColor = Colors.transparent;
        textColor = Colors.black;
        border = const BorderSide(color: Colors.grey);
        break;
      case ChipVariant.colored:
        backgroundColor = Colors.green[100]!;
        textColor = Colors.green[900]!;
        break;
    }

    return Chip(
      label: Text(label, style: TextStyle(color: textColor)),
      backgroundColor: backgroundColor,
      shape: RoundedRectangleBorder(
        side: border ?? BorderSide.none,
        borderRadius: BorderRadius.circular(16.0),
      ),
      onDeleted: onDeleted,
      deleteIcon: onDeleted != null ? const Icon(Icons.close, size: 16) : null,
    );
  }
}