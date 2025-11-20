import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}


class _HomeState extends State<Home> {
  List<String> title = [
    "Office Project",
    "Personal Project",
    "Daily Study",
    "Office Project",
    "Personal Project",
    "Daily Study",
  ];
  List<String> task = [
    "23 Tasks",
    "30 Tasks",
    "30 Tasks",
    "23 Tasks",
    "30 Tasks",
    "30 Tasks",
  ];
  List<String> app = [
    "Grocery shopping app\ndesign",
    "Uber Eats redesign\nchallange",
    "Grocery shopping app\ndesign",
    "Uber Eats redesign\nchallange",
    "Grocery shopping app\ndesign",
    "Uber Eats redesign\nchallange",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //  backgroundColor:Color(0xffFFFFFF),
      appBar: AppBar(
        title: ListTile(
          leading: Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: NetworkImage(
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSdCF6irU5tUz_Vn_VwG7lyffkde1rFV7dZAg&s",
                ),
                fit: BoxFit.fill,
              ),
            ),
          ),
          title: Text(
            "Hello!",
            style: TextStyle(fontSize: 14, color: Colors.black),
          ),
          subtitle: Text(
            "Livia Vaccaro",
            style: TextStyle(fontSize: 18, color: Colors.black),
          ),
          trailing: IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications_active_rounded, color: Colors.black),
          ),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 146,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: Colors.indigo,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Your today’s task\nalmost done!",
                            style: TextStyle(fontSize: 13, color: Colors.white),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.list,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          alignment: Alignment.center,
                          height: 38,
                          width: 111,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            "View Task",
                            style: TextStyle(
                              color: Colors.indigo,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),
              Text(
                "In Progress",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 150,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: title.length,
                  // shrinkWrap: true,
                  // physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 3),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        width: 220,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Color(0xffE7F3FF),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  title[index],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black,
                                  ),
                                ),
                                Image(
                                  image: NetworkImage(
                                    "https://thumbs.dreamstime.com/z/open-book-colorful-pages-28300008.jpg?ct=jpeg",
                                  ),
                                  height: 35,
                                  width: 40,
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            Text(
                              app[index],
                              style: TextStyle(
                                fontSize: 17,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 24),
              Text(
                "Task Groups",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              ListView.builder(
                // scrollDirection: Axis.horizontal,
                itemCount: title.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Container(
                      height: 66,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Color(0xffE7F3FF),
                      ),
                      child: ListTile(
                        leading: Image(
                          image: NetworkImage(
                            "https://thumbs.dreamstime.com/z/open-book-colorful-pages-28300008.jpg?ct=jpeg",
                          ),
                          width: 50,
                        ),
                        title: Text(
                          title[index],
                          style: TextStyle(fontSize: 15, color: Colors.black),
                        ),
                        subtitle: Text(
                          task[index],
                          style: TextStyle(fontSize: 12, color: Colors.black),
                        ),
                        trailing: Icon(Icons.percent),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),

    );
  }
}
