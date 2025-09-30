import 'package:flutter/material.dart';

class ButtonStylist extends StatelessWidget {
  const ButtonStylist({
    required this.onPressed,
    required this.child,
    super.key,
  });

  final Widget child;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.cyan[700],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
      ),
      onPressed: onPressed,
      child: child,
    );
  }
}
