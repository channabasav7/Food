import 'package:flutter/material.dart';

class ItemTrait extends StatelessWidget {
  final String text;
  final IconData icon;
  const ItemTrait({required this.text, required this.icon, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white),
        SizedBox(width: 2),
        Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
