import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';

import '../Home/home.dart';
import '../Page2/page2.dart';
import '../Page3/page3.dart';
import '../Page4/page4.dart';
import '../Page5/page5.dart';

class Home1 extends StatefulWidget {
  const Home1({super.key});

  @override
  State<Home1> createState() => _Home1State();
}

class _Home1State extends State<Home1> {
  int page = 0;
  GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();
  final List<Widget> pages = [Home(), Page2(), Page3(), Page4(), Page5()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[page],
      bottomNavigationBar: CurvedNavigationBar(
        key: _bottomNavigationKey,
        index: 0,
        items: [
          Icon(
            Icons.home,
            size: 30,
            color: page == 0 ? Colors.white : Colors.indigo,
          ),
          Icon(
            Icons.date_range,
            size: 30,
            color: page == 1 ? Colors.white : Colors.indigo,
          ),
          Icon(
            Icons.add,
            size: 30,
            color: page == 2? Colors.white : Colors.indigo,
          ),
          Icon(
            Icons.file_copy_sharp,
            size: 30,
            color: page == 3? Colors.white : Colors.indigo,
          ),
          Icon(
            Icons.person,
            size: 30,
            color: page == 4? Colors.white : Colors.indigo,
          ),
        ],
        color: Color(0xffEEE9FF),
        buttonBackgroundColor: Colors.indigo,
        backgroundColor: Color(0xffEEE9FF),
        animationCurve: Curves.fastEaseInToSlowEaseOut,
        animationDuration: Duration(milliseconds: 600),
        onTap: (index) {
          setState(() {
            page = index;
          });
        },
        //  letIndexChange: (index) => true,
      ),
    );
  }
}
