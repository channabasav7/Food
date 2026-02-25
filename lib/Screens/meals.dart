import 'package:flutter/material.dart';
import 'package:foodrecepies/Data/MealsData.dart';
import 'package:foodrecepies/Models/MealsModel.dart';
import 'package:foodrecepies/Screens/mealsDetails.dart';
import 'package:foodrecepies/Widgets/item_trait.dart';

class Meals extends StatelessWidget {
  final String title;
  final String catId;
  const Meals({required this.catId, required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    List<MealsModel> filteredmeals = meals.where((meals) { //
      return meals.categories.contains(catId);
    }).toList();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: ListView.builder(
          itemCount: filteredmeals.length,
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        Mealsdetails(meals: filteredmeals[index]),
                  ),
                );
              },
              child: Card(
                clipBehavior: Clip.hardEdge,
                elevation: 4,
                child: Stack(
                  children: [
                    Hero(
                      tag: filteredmeals[index].id,
                      child: Image.asset(
                        filteredmeals[index].imageUrl,
                        width: MediaQuery.of(context).size.width,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        color: Colors.black54,
                        padding: const EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 44,
                        ),
                        child: Column(
                          children: [
                            Text(
                              filteredmeals[index].title,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Row(
                              children: [
                                ItemTrait(
                                  icon: Icons.schedule,
                                  text: '${filteredmeals[index].duration} min',
                                ),
                                ItemTrait(
                                  text: filteredmeals[index].complexity.name,
                                  icon: Icons.work,
                                ),
                                ItemTrait(
                                  text: filteredmeals[index].affordability.name,
                                  icon: Icons.attach_money,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
