import 'package:flutter/material.dart';

class screen_3 extends StatefulWidget {
  const screen_3({super.key});

  @override
  State<screen_3> createState() => _screen_3State();
}

class _screen_3State extends State<screen_3> {

  void profileButton(){
    print("My Profile entered");
  }
  void settingButton(){
    print("Settings entered");
  }
  void favoriteButton(){
    print("Clicked Favorite button");
  }
  void aboutButton(){
    print("About Us");
  }
  void logoutButton(){
    print("Logging out");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        title: Text(
          "My Profile",
          style: TextStyle(
            color: Colors.pink.shade800,
            fontWeight: FontWeight.bold
          ),
        ),
        backgroundColor: Colors.pink.shade50,
        elevation: 0,
        actions: [
            Icon(
              Icons.notifications_none_rounded,
              color: Colors.pink.shade600,
            ),
          SizedBox(width: 35)
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
            padding: EdgeInsets.all(20),
          child: Column(
            children: [
              SizedBox(height: 10),
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.pink.shade100,
                child: Icon(
                  Icons.person,
                  size: 55,
                  color: Colors.brown.shade600,
                ),
              ),
              SizedBox(height: 15),
              Text("Hello, User!",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown.shade500,
                ),
              ),
              SizedBox(height: 5),
              Text("Good to see you again",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 30),
              profileCard(
                icon: Icons.person_outline_rounded,
                title: "My Profile",
                subtitle: "View and edit your profile",
                onTap: profileButton,
              ),
              SizedBox(height: 15),
              profileCard(
                  icon: Icons.settings_outlined,
                  title: "Settings",
                  subtitle: "Manage your settings",
                  onTap: settingButton,
              ),
              SizedBox(height: 15),
              profileCard(
                icon: Icons.favorite_rounded,
                title: "Favorites",
                subtitle: "View your favorite users",
                onTap: favoriteButton,
              ),
              SizedBox(height: 15),
              profileCard(
                icon: Icons.info_outline_rounded,
                title: "About Us",
                subtitle: "Know more about us",
                onTap: aboutButton,
              ),
              SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                    onPressed: logoutButton,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink.shade200,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text("Logout",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
  Widget profileCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.15),
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 55,
              width: 55,
              decoration: BoxDecoration(
                color: Colors.pink.shade50,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(
                icon,
                size: 28,
                color: Colors.pink.shade300,
              ),
            ),
            SizedBox(width: 15),
            Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown.shade600,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.blueGrey,
                      ),
                    )
                  ],
                )
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 25,
              color: Colors.pink.shade300,
            )
          ],
        ),
      ),
    );
  }
}
