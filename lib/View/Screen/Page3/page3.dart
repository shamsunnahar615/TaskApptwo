import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../Core/AppRoute/app_route.dart';
import '../../CustomTextFormField/customTextField.dart';

class Page3 extends StatefulWidget {
  const Page3({super.key});

  @override
  State<Page3> createState() => _Page3State();
}

class _Page3State extends State<Page3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor:Colors.green,
      appBar: AppBar(centerTitle: true, title: Text("Add Project")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CostomFromField(hintText: "Task Group", labelText: "TaskGroup"),
            SizedBox(height: 20),
            CostomFromField(hintText: "Project Name", labelText: "ProjectName"),
            SizedBox(height: 20),
            CostomFromField(hintText: "Description", labelText: "Description"),
            SizedBox(height: 20),
            CostomFromField(hintText: "Star Date", labelText: "StarDate"),
            SizedBox(height: 20),
            CostomFromField(hintText: "End Date", labelText: "EndDate"),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 22, vertical: 52),
              child: GestureDetector(
                onTap: () {
                  Get.toNamed(AppRoute.home);
                },
                child: Container(
                  height: 52,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      "Add Project",
                      style: TextStyle(color: Color(0xffFFFFFF), fontSize: 16),
                    ),
                    // SizedBox(width:3),
                    // Icon(Icons.arrow_forward,color:Color(0xffFFFFFF),)
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
