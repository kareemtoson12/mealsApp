import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meals/core/colors_manager.dart';
import 'package:meals/core/style_manager.dart';
import 'package:meals/features/home/widgets/category_widget.dart';
import 'package:meals/features/home/widgets/meal_widget.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final categories = ['Breakfast', 'Lunch', 'Dinner'];
  int selectedIndex = 0;
  int selectedIndexforNavigation = 0;
  bool isFav = false;

  void indexSelected(int index) {
    setState(() {
      selectedIndexforNavigation = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        onTap: indexSelected,
        fixedColor: ColorsManager.primaryColor,
        backgroundColor: Colors.white,
        currentIndex: selectedIndexforNavigation,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
          BottomNavigationBarItem(
            icon: Icon(Icons.notification_add),
            label: '',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset('assets/Sun.png'),
                  SizedBox(width: 5),
                  Text(
                    'Good Morning',
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        color: Colors.black87,
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Spacer(),
                  Image.asset('assets/Sun.png'),
                ],
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Category', style: StyleManager.blackHeaderText),
                  Text(
                    'seeAll',
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        color: ColorsManager.primaryColor,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: CategoryWidget(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        title: categories[index],
                        isSelected: index == selectedIndex,
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 15),
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 2 / 2.8,
                  ),

                  itemCount: 4,
                  itemBuilder: (context, index) => MealWidget(
                    isFavorite: isFav,
                    onTap: () {
                      setState(() {
                        isFav = !isFav;
                      });
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
