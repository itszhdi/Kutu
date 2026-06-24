import 'package:flutter/material.dart';

class MainButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool isLoading;

  const MainButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor:
              backgroundColor ?? Theme.of(context).colorScheme.onSurface,
          foregroundColor:
              foregroundColor ?? Theme.of(context).colorScheme.surface,
          padding: const EdgeInsets.symmetric(vertical: 5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          textStyle: Theme.of(context).textTheme.bodyLarge,
          elevation: 0,
          disabledBackgroundColor:
              (backgroundColor ?? Theme.of(context).colorScheme.onSurface)
                  .withOpacity(0.6),
        ),

        child: isLoading
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color:
                      foregroundColor ?? Theme.of(context).colorScheme.surface,
                ),
              )
            : Text(text),
      ),
    );
  }
}
