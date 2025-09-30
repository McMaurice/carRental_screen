import 'package:flutter/material.dart';

class TextStylist extends StatelessWidget {
  const TextStylist(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.cyan[900],
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
    );
  }
}
