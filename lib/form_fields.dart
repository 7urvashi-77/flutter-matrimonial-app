import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_demo/dbHelper.dart';
import 'package:flutter_demo/user.dart';
import 'package:intl/intl.dart';

import 'user_list.dart';

class FormFields extends StatefulWidget {
  User? user;
  FormFields({this.user});

  @override
  State<FormFields> createState() => _FormFieldsState();
}

class _FormFieldsState extends State<FormFields> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController confirmPassController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController cityController = TextEditingController();

  String gender = "Male";

  List<String> selectedHobbies = [];

  List<String> hobbyList = ["Reading", "Sports", "Music", "Travel", "Drawing"];

  DateTime selectedDOB = DateTime.now();

  @override
  void initState() {
    super.initState();
    setUserData();
    dobController.text = DateFormat("dd/MM/yyyy").format(selectedDOB);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade100,
      appBar: AppBar(
        title: Text(widget.user == null ? "Add User" : "Edit User",),
        backgroundColor: Colors.deepPurple.shade200,
        centerTitle: true,
        elevation: 3,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(4),
          child: Column(
          children: [
          EditTextWidget(
            txtcontroller: nameController,
            hint: "Enter Name",
            keyboardType: TextInputType.name,
          ),
          EditTextWidget(
            txtcontroller: emailController,
            hint: "Enter Email",
            keyboardType: TextInputType.emailAddress,
          ),
          EditTextWidget(
            txtcontroller: phoneController,
            hint: "Enter Mobile no.",
            keyboardType: TextInputType.number,
          ),
          EditTextWidget(
            txtcontroller: cityController,
            hint: "Enter City",
            keyboardType: TextInputType.name,
          ),
          Padding(
              padding: EdgeInsets.all(8.0),
            child: TextFormField(
              onTap: () async {
                selectedDOB =
                    await showDatePicker(
                        context: context,
                        initialDate: selectedDOB!,
                        firstDate: DateTime(1925),
                        lastDate: DateTime.now(),
                    ) ??
                DateTime.now();
                if(selectedDOB != null) {
                  dobController.text = DateFormat(
                    "dd/MM/yyyy",
                  ).format(selectedDOB);
                  setState(() {});
                }
              },
              readOnly: true,
              controller: dobController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Select Date of Birth",
              ),
            ),
          ),
          EditTextWidget(
            txtcontroller: passController,
            hint: "Enter Password",
            isPass: true,
          ),
          EditTextWidget(
            txtcontroller: confirmPassController,
            hint: "Enter Confirm Password",
            isPass: true,
          ),
          Text(
            "Select Gender",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple.shade900,),
          ),
          RadioListTile(
            title: Text("Male"),
              secondary: Icon(Icons.male_rounded),
              value: "Male",
            groupValue: gender,
            activeColor: Colors.deepPurple,
            onChanged: (value) {
              gender = value!;
              setState(() {});
            },
          ),
          RadioListTile(
            title: Text("Female"),
            secondary: Icon(Icons.female_rounded),
            value: "Female",
            groupValue: gender,
            activeColor: Colors.deepPurple,
            onChanged: (value) {
              gender = value!;
              setState(() {});
            },
          ),
          Text(
            "Hobbies: ",
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              color: Colors.deepPurple.shade900,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:
            hobbyList
            .map(
                (hobby) => CheckboxListTile(
                  title: Text(hobby),
                    controlAffinity: ListTileControlAffinity.leading,
                    value: selectedHobbies.contains(hobby),
                  activeColor: Colors.deepPurple,
                    onChanged: (value) {
                    setState(() {
                      if(value!) {
                        selectedHobbies.add(hobby);
                      } else {
                        selectedHobbies.remove(hobby);
                      }
                    });
                    },
                ),
            ).toList(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                  onPressed: () {
                    insertUser();
                  },
                  child: Text("Submit"),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.deepPurple,
                  padding: EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 13,
                    ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
              SizedBox(width: 24),
              ElevatedButton(
                  onPressed: () {
                    clear();
                    setState(() {});
                  },
                  child: Text("clear"),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.redAccent,
                  padding: EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
        ),
    ),
    );
  }
  Widget EditTextWidget({
    txtcontroller,
    hint,
    isPass = false,
    keyboardType,
}) {
    return Padding(
        padding: EdgeInsets.all(4.0),
      child: TextFormField(
        keyboardType: keyboardType,
        obscureText: isPass,
        controller: txtcontroller,
        decoration: InputDecoration(
          labelText: hint,

          filled: true,
          fillColor: Colors.white,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Colors.deepPurple.shade200,
            ),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Colors.deepPurple,
              width: 2,
            ),
          ),

          contentPadding: EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 15,
          ),
        ),
      ),
    );
  }
  void clear() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    //dobController.clear();
    selectedDOB = DateTime.now();
    cityController.clear();
    passController.clear();
    selectedHobbies.clear();
    confirmPassController.clear();
  }
  void setUserData(){
    if(widget.user!=null){
      nameController.text = widget.user!.FullName;
      emailController.text = widget.user!.Email;
      phoneController.text = widget.user!.Mobile.toString();
      cityController.text = widget.user!.City;
      passController.text = widget.user!.Pass;
      confirmPassController.text = widget.user!.ConfirmPass;
      selectedHobbies = List<String>.from(jsonDecode(widget.user!.Hobbies));
      selectedDOB = DateTime.parse(widget.user!.DoB);
      gender = widget.user!.Gender;
    }
  }
  Future<void> insertUser() async {
    DBHelper db = DBHelper();

    User user = User();

    user.FullName = nameController.text;
    user.Email = emailController.text;
    user.Hobbies = jsonEncode(selectedHobbies);
    user.Gender = gender;
    user.City = cityController.text;
    user.Pass = passController.text;
    user.ConfirmPass = confirmPassController.text;
    user.DoB = selectedDOB.toIso8601String();
    user.Mobile = int.tryParse(phoneController.text) ?? 0;

    if (widget.user == null) {
      int value = await db.insertUser(user);

      if (value != 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Data inserted Successfully"),
          ),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => UserList(),
          ),
        );
      }
    } else {
      user.UserID = widget.user!.UserID;
      user.isFav = widget.user!.isFav;

      int value = await db.updateUser(user);

      if (value != 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Data updated Successfully"),
          ),
        );

        Navigator.pop(context);
      }
    }
  }
  
}