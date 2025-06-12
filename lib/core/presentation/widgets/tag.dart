import 'package:flutter/material.dart';

class Tag extends StatelessWidget {
  final String label;
  final Color? color;
  final Color? textColor;

  const Tag({super.key, required this.label, this.color, this.textColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      decoration: BoxDecoration(
        color: color ?? Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label,
          style: TextStyle(fontSize: 12, color: textColor ?? Colors.black)),
    );
  }
}
