import 'package:flutter/material.dart';
import 'package:meals/core/colors_manager.dart';
import 'package:meals/core/style_manager.dart' show StyleManager;

class CategoryWidget extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryWidget({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 90,
        width: 125,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected
              ? ColorsManager.primaryColor
              : Colors.grey.withOpacity(0.3),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(
            title,
            style: isSelected
                ? StyleManager.whiteSubText
                : StyleManager.whiteSubText.copyWith(color: Colors.black),
          ),
        ),
      ),
    );
  }
}
