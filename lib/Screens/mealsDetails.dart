import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foodrecepies/Models/MealsModel.dart';
import 'package:foodrecepies/providers/favorites_provider.dart';

class Mealsdetails extends ConsumerWidget {
  final MealsModel meals;
  const Mealsdetails({required this.meals, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFav = ref.watch(favoriteMealsProvider).contains(meals);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          meals.title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 26,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              final wasAdded = ref
                  .read(favoriteMealsProvider.notifier)
                  .toggleMealFavoriteStatus(meals);

              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    wasAdded ? 'Added to favorites.' : 'Removed from favorites.',
                  ),
                  backgroundColor: wasAdded ? Colors.green : Colors.red,
                ),
              );
            },
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) {
                return RotationTransition(
                  turns: Tween(begin: 0.8, end: 1.0).animate(animation),
                  child: child,
                );
              },
              child: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: isFav ? Colors.pink : Colors.white,
                key: ValueKey(isFav),
              ),
            ),
          ),
        ],
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: meals.id,
                child: Image.asset(
                  meals.imageUrl,
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 14),
              const Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8.0,
                ),
                child: Text(
                  'Ingredients',
                  style: TextStyle(
                    color: Colors.orangeAccent,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ...meals.ingredients.map((item) {
                return Text(item, style: const TextStyle(color: Colors.white));
              }),
              const SizedBox(height: 14),
              const Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8.0,
                ),
                child: Text(
                  'Steps',
                  style: TextStyle(
                    color: Colors.orangeAccent,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              ...meals.steps.map((item) {
                return Text(item, style: const TextStyle(color: Colors.white));
              }),
            ],
          ),
        ),
      ),
    );
  }
}
