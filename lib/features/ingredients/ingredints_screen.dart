import 'package:flutter/material.dart';
import 'package:meals/core/style_manager.dart';

class IngredintsScreen extends StatefulWidget {
  const IngredintsScreen({super.key});

  @override
  State<IngredintsScreen> createState() => _IngredintsScreenState();
}

class _IngredintsScreenState extends State<IngredintsScreen> {
  bool isFavorite = false;
  void onTap(bool isfav) {
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(15),
          child: Column(
            children: [
              Stack(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 350,
                    child: Image.asset('assets/meals.png', fit: BoxFit.contain),
                  ),

                  Positioned(
                    top: 14,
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
                              onPressed: () {
                                onTap(true);
                              },
                              icon: Icon(Icons.favorite),
                              color: Colors.red,
                            )
                          : IconButton(
                              onPressed: () {
                                onTap(false);
                              },
                              icon: Icon(Icons.favorite),
                              color: Colors.grey,
                            ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                children: [
                  Text(
                    'Healthy Taco Salad ',
                    style: StyleManager.blackHeaderText,
                  ),
                  Spacer(),

                  Text(
                    '15 ',
                    style: StyleManager.whiteSubText.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                  Icon(Icons.timer, color: Colors.grey),
                ],
              ),

              Text(
                'This Healthy Taco Salad is the universal delight of taco night View More',
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Icon(Icons.eco),
                  ),
                  SizedBox(width: 4),
                  Text('65g carbs'),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Icon(Icons.eco),
                  ),
                  SizedBox(width: 10),
                  Text('65g carbs'),
                ],
              ),
              SizedBox(width: 30),
            ],
          ),
        ),
      ),
    );
  }
}
