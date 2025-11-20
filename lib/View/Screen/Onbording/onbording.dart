import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../Core/AppRoute/app_route.dart';

class Onbording extends StatefulWidget {
  const Onbording({super.key});

  @override
  State<Onbording> createState() => _OnbordingState();
}

class _OnbordingState extends State<Onbording> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xffE0E0E0),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 350,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/image/coffee-break.png"),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 64, vertical: 20),
              child: Text(
                "Task Management &\nTo-Do List",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 54),
              child: Text(
                "This productive tool is designed to help \nyou better manage your task\n project-wise conveniently!",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.black),
              ),
            ),
            Padding(
              padding:EdgeInsets.symmetric(horizontal:22,vertical:52),
              child: GestureDetector(
                onTap:(){
                  Get.toNamed(AppRoute.home1);
                },
                child: Container(
                  height:52,
                  width:double.maxFinite,
                  decoration:BoxDecoration(
                    color:Colors.indigo,
                    borderRadius:BorderRadius.circular(20),
                  ),
                  child:Row(
                    mainAxisAlignment:MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(width:55),
                      Text("Let’s Start", style:TextStyle(color:Color(0xffFFFFFF),fontSize:16),),
                      SizedBox(width:3),
                      Icon(Icons.arrow_forward,color:Color(0xffFFFFFF),)
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
    );
  }
}
