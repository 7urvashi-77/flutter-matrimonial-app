import 'package:flutter/material.dart';
import 'package:flutter_demo/dbHelper.dart';
import 'package:flutter_demo/user.dart';

class Insertuser extends StatefulWidget {
  const Insertuser({super.key});

  @override
  State<Insertuser> createState() => _InsertuserState();
}

class _InsertuserState extends State<Insertuser> {
  int userCount = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(onPressed: () async {
            User user = User();
            user.FullName = "Urvi";
            user.Email = "urvi@gmail.com";
            user.Mobile = 123456555;
            user.Pass = "";
            user.ConfirmPass = "";
            user.Hobbies = "";
            user.Gender = "Female";
            user.City = "Rajkot";
            user.DoB = DateTime.now().toIso8601String();

            DBHelper db = DBHelper();
            userCount = await db.insertUser(user);
            setState(() {

            });
          }, child: Text("Insert User")),
          Text("Count = $userCount"),
        ],
      ),
    );
  }
}
