import 'package:flutter/material.dart';

class CustomTabBar extends StatefulWidget {
  double? width;
  int currentIndex = 0;

  CustomTabBar({
    super.key,
    required this.width,
    required this.currentIndex,
  });

  @override
  State<CustomTabBar> createState() => _CustomTabBarState();
}

class _CustomTabBarState extends State<CustomTabBar> {
  final List<String> tabBarName = ["All", "To do", "In Progress"];
  int screenIndex = 0;


  @override
  void initState() {
    screenIndex = widget.currentIndex;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(tabBarName.length, (index) {
        // screenIndex == index;
        return GestureDetector(
          onTap:(){setState(() {
            screenIndex=index;
          });},
          child: Container(
            alignment:Alignment.center,
            height:24,
            width: widget.width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: screenIndex == index ? Colors.indigo : Colors.white30,
            ),
            child: Text(
              tabBarName[index],
              style: TextStyle(
                color: screenIndex == index ? Colors.white : Colors.indigo,
              ),
            ),
          ),
        );
      }),
    );
  }
}
