import 'package:flutter/material.dart';
// import 'package:khazna/core/funcations/responsive.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isLoading = false,
    this.color,
    this.icon,
  });

  final String text;
  final VoidCallback? onTap;
  final bool isLoading;
  final Color? color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final style = color == null
        ? null
        : FilledButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
          );
    final onPressed = isLoading ? null : onTap;
    final label = isLoading
        ? SizedBox.square(
            dimension: 22,
            child: CircularProgressIndicator(
              color: Theme.of(context).colorScheme.onPrimary,
              strokeWidth: 2,
            ),
          )
        : Text(text);
    return icon == null || isLoading
        ? FilledButton(style: style, onPressed: onPressed, child: label)
        : FilledButton.icon(
            style: style,
            onPressed: onPressed,
            icon: Icon(icon),
            label: label,
          );
  }
}
