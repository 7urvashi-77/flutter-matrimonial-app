import 'package:flutter/material.dart';

class screen_2 extends StatefulWidget {
  const screen_2({super.key});

  @override
  State<screen_2> createState() => _screen_2State();
}

class _screen_2State extends State<screen_2> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();

  bool hidePass = true;
  bool hideConfirmPass = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.blue.shade100,
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              width: 400,
              height: 600,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [
                  Image.asset("assets/images/sign up.png",height: 100,width: 200,fit: BoxFit.contain,),
                  SizedBox(height: 10,),
                  Text("Sign Up",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold
                  ),
                  ),
                  SizedBox(height: 8,),
                  Text("Create an Account, It's free",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: 35),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      controller: emailController,
                      decoration: InputDecoration(
                        labelText: "Email",
                        border: UnderlineInputBorder()
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      controller: passController,
                      obscuringCharacter: "*",
                      obscureText: hidePass,
                      decoration: InputDecoration(
                        labelText: "Password",
                        suffixIcon: IconButton(
                            icon: Icon(
                                hidePass ? Icons.visibility_off : Icons.visibility
                            ),
                          onPressed: () {
                              setState(() {
                                hidePass = !hidePass;
                              });
                          },
                        ),
                        border: UnderlineInputBorder()
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      controller: confirmPassController,
                      obscuringCharacter: "*",
                      obscureText: hideConfirmPass,
                      decoration: InputDecoration(
                          labelText: "Confirm Password",
                          suffixIcon: IconButton(
                            icon: Icon(
                                hideConfirmPass ? Icons.visibility_off : Icons.visibility
                            ),
                            onPressed: () {
                              setState(() {
                                hideConfirmPass = !hideConfirmPass;
                              });
                            },
                          ),
                          border: UnderlineInputBorder()
                      ),
                    ),
                  ),
                  SizedBox(height: 40),
                  SizedBox(
                    width: 300,
                    height: 50,
                    
                    child: ElevatedButton(onPressed: () {
                      if(passController.text.isEmpty){
                        print("Please Enter Password!!");
                      }
                      else if(confirmPassController.text.isEmpty){
                        print("Please Confifrm Password!!");
                      }
                      else if(passController.text != confirmPassController.text){
                        print("Password doesn't match!!");
                      }
                      else{
                        print("===== SIGN UP =====");
                        print("Email : ${emailController.text}");
                        print("Password : ${passController.text}");
                        print("Confirm Password : ${confirmPassController.text}");
                      }
                    }, child: Text("Sign Up",
                      style: TextStyle(
                        fontSize: 16
                      ),
                    ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Text("Already have an Account?",
                    style: TextStyle(
                      color: Colors.grey
                    ),
                  ),
                  TextButton(onPressed: () {
                    print("Login button clicked");
                  }, 
                      child: Text("Log In"))
                ],
              ),

            ),
          ),
        ),
      ),

    );
  }
}
