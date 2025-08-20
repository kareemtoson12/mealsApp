import 'package:flutter/material.dart';
import 'package:meals/core/style_manager.dart';
import 'package:meals/features/ingredients/ingredints_screen.dart';

class MealWidget extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onTap;
  const MealWidget({super.key, required this.isFavorite, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,

      padding: EdgeInsets.all(10),
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => IngredintsScreen()),
                  );
                },
                child: SizedBox(
                  width: double.infinity,
                  height: 140,
                  child: Image.asset('assets/meal.png', fit: BoxFit.contain),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: isFavorite
                      ? IconButton(
                          onPressed: onTap,
                          icon: Icon(Icons.favorite),
                          color: Colors.red,
                        )
                      : IconButton(
                          onPressed: onTap,
                          icon: Icon(Icons.favorite),
                          color: Colors.grey,
                        ),
                ),
              ),
            ],
          ),
          Expanded(
            child: Text(
              'Healthy Taco Salad with fresh vegetable',
              style: StyleManager.blackHeaderText.copyWith(fontSize: 20),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(Icons.local_fire_department, color: Colors.grey),
              Text('64 Kcal'),
              Icon(Icons.timer, color: Colors.grey),
              Text('12 Min'),
            ],
          ),
        ],
      ),
    );
  }
}
