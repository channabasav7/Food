import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:foodrecepies/Models/MealsModel.dart';

class FavoriteMealsNotifier extends StateNotifier<List<MealsModel>> {
  FavoriteMealsNotifier(): super([]);

  bool toggleMealFavoriteStatus(MealsModel meal) {
    bool mealIsFavorite = state.contains(meal);
    if (mealIsFavorite) {
      state = state.where((m) => m.id != meal.id).toList();
      return false;
    }
    else {
      state = [...state, meal];
      return true;
    }
  }
}

final favoriteMealsProvider = StateNotifierProvider<FavoriteMealsNotifier, List<MealsModel>>((ref) {
  return FavoriteMealsNotifier();
});