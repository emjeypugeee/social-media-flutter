import 'package:flutter/material.dart';

class CustomBottomNavigator extends StatelessWidget {
  const CustomBottomNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return SizedBox(
      width: screenWidth,
      height: screenHeight * 0.13,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          Icon(Icons.home_filled, size: 30),
          Icon(Icons.search, size: 30),
          Icon(Icons.add_box_outlined, size: 30),
          Icon(Icons.favorite_border, size: 30),
          Icon(Icons.person_outline, size: 30),
        ],
      ),
    );
  }
}
