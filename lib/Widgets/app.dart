import 'package:flutter/material.dart';
import 'package:foodrecepies/Screens/Homescreen.dart';
import 'package:google_fonts/google_fonts.dart' show GoogleFonts;
import 'package:foodrecepies/Screens/mealsCategory.dart';

class FoodCategory extends StatelessWidget {
  const FoodCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color.fromARGB(255, 180, 11, 57),
        ),
        textTheme: GoogleFonts.latoTextTheme(),
        scaffoldBackgroundColor: Colors.black,
      ),
      debugShowCheckedModeBanner: false,
      home: const Homescreen(),
    );
  }
}
