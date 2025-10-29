import 'package:flutter/material.dart';

enum AvatarVariant { circular, rounded, square }

class CustomAvatar extends StatelessWidget {
  final String? imageUrl;
  final String? initials;
  final AvatarVariant variant;
  final double size;
  final Color? backgroundColor;

  const CustomAvatar({
    super.key,
    this.imageUrl,
    this.initials,
    this.variant = AvatarVariant.circular,
    this.size = 50,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.grey[300],
        shape: variant == AvatarVariant.circular
            ? BoxShape.circle
            : (variant == AvatarVariant.rounded
                ? BoxShape.rectangle
                : BoxShape.rectangle),
        borderRadius: variant == AvatarVariant.rounded
            ? BorderRadius.circular(8.0)
            : null,
      ),
      child: imageUrl != null
          ? Image.network(imageUrl!, fit: BoxFit.cover)
          : Center(
              child: Text(
                initials ?? 'A',
                style: TextStyle(color: Colors.black, fontSize: size * 0.4),
              ),
            ),
    );
  }
}