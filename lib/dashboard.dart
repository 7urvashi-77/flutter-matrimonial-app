import 'package:flutter/material.dart';
import 'package:flutter_demo/form_fields.dart';
import 'user_list.dart';
import 'bottom_nav.dart';

import 'form_fields.dart';
class dashboard extends StatelessWidget {
  const dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.deepPurple.shade100,
        appBar: AppBar(
          title: Text("Matrimonial"),
          backgroundColor: Colors.deepPurple.shade200,
          centerTitle: true,
        ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),

        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20),

              Text(
                "Welcome!",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 5),

              Text(
                "Choose an option",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                ),
              ),

              SizedBox(height: 15),

              Row(
                children: [
                  dbutton(
                    context,
                    title: "Add User",
                    img: "assets/images/img1.jpg",
                  ),

                  dbutton(
                    context,
                    title: "User List",
                    img: "assets/images/img2.jpg",
                  ),
                ],
              ),

              SizedBox(height: 10),

              Row(
                children: [
                  dbutton(
                    context,
                    title: "Favorite User",
                    img: "assets/images/img3.jpg",
                  ),

                  dbutton(
                    context,
                    title: "About Us",
                    img: "assets/images/img4.jpg",
                  ),
                ],
              ),

              SizedBox(height: 10),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNav(
        selectedIndex: 0,
      ),
        );
  }
  Widget dbutton(context,{required img,required title}){
    return Expanded(

      child: Container(
      margin: EdgeInsets.all(8.0),
      height: 170,
      child: Card(
        elevation: 5,
        color: Colors.yellowAccent.shade100,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)
        ),
        child: InkWell(
          onTap: () {
            if (title == "Add User") {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FormFields(),
                ),
              );
            }
            else if (title == "User List") {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UserList(),
                ),
              );
            }
            else if (title == "Favorite User") {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UserList(
                    fromFav: true,
                  ),
                ),
              );
            }
            else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(title),
                  duration: Duration(seconds: 1),
                ),
              );
            }
          },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(img,height: 70,width: 70,),
            SizedBox(height: 12),
            Text(title,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 17,fontWeight: FontWeight.bold),)
          ],
        ),
      ),
      ),
      ),
    );
  }
}
