import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foodrecepies/Widgets/app.dart';

void main() {
  runApp(
    const ProviderScope(
      child: FoodCategory(),
    ),
  );
}
