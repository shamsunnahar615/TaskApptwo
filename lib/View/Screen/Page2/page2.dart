import 'package:flutter/material.dart';

import '../../TabBar/tab_bar.dart';

class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        centerTitle:true,
        backgroundColor:Colors.greenAccent,
        title:Text("Today’s Tasks"),
      ),
      body:Column(
        children: [
          TabBar(tabs:[
            CustomTabBar(width:66,currentIndex:0),
            CustomTabBar(width:85,currentIndex:1),
            CustomTabBar(width:126,currentIndex:2),
          ]),

        ],
      ),
    );
  }
}
