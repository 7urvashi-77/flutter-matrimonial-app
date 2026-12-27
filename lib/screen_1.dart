import 'package:flutter/material.dart';

class screen_1 extends StatelessWidget {
  const screen_1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lime.shade50,
      body: Padding(
        padding: const EdgeInsets.all(58.0),
        child: Column(
          children: [
            Center(child: Text("Welcome",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 55.0
            ),)
            ),
            Center(child: Text("Here you log in Securely",
              style: TextStyle(
                fontSize: 20.0,
                color: Colors.grey,
              ),
            ),
            ),
            Padding(
              padding: const EdgeInsets.all(88.0),
              child: Center(
                child: Image.asset("assets/images/character.webp",
                  height: 300,
              ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Center(
                child: TextButton(
                    onPressed: (){
                      print('Logged in!');
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                          horizontal: 100.0, vertical: 20.0),
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      side: const BorderSide(
                        color: Colors.black,
                        width: 2.0,
                      ),
                      textStyle: const TextStyle(fontSize: 38),
                    ),
                    child: const Text('Log in'),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Center(
                child: TextButton(
                  onPressed: (){
                    print('Signed in!');
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                        horizontal: 100.0, vertical: 20.0),
                    backgroundColor: Colors.lightBlue.shade100,
                    foregroundColor: Colors.black,
                    side: const BorderSide(
                      color: Colors.black,
                      width: 2.0,
                    ),
                    textStyle: const TextStyle(fontSize: 38),
                  ),
                  child: const Text('Sign in'),
                ),
              ),
            )

          ],
        ),
      ),
    );
  }
}
