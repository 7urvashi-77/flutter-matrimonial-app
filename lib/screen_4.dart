import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class screen_4 extends StatefulWidget {
  const screen_4({super.key});

  @override
  State<screen_4> createState() => _screen_4State();
}

class _screen_4State extends State<screen_4> {
  int selectedIndex = 0;

  final List<Map<String,String>> yogaList = [
    {
      "image" : "assets/images/yoga1.png",
      "name" : "Dhyana",
      "time" : "10 Minutes",
    },
    {
      "image" : "assets/images/yoga2.png",
      "name" : "Vrikshasana",
      "time" : "15 Minutes",
    },
    {
      "image" : "assets/images/yoga3.png",
      "name" : "Warrior Pose",
      "time" : "20 Minutes",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.indigo.shade400,
        title: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.person,
                color: Colors.indigo.shade400,
              ),
            ),
            SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Current Location",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white70,
                  ),
                ),
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      size: 15,
                      color: Colors.white,
                    ),
                    SizedBox(width: 5),
                    Text("Ahemdabad",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.white,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                    Icon(Icons.keyboard_arrow_down,
                      size: 17,
                      color: Colors.white,
                    )
                  ],
                )
              ],
            ),
            Spacer(),
            Icon(Icons.notifications_rounded,
              color: Colors.white,
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(20, 10, 20, 25,),
            decoration: BoxDecoration(
              color: Colors.indigo.shade400,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(35),
                bottomRight: Radius.circular(35),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Hello, User!",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                  ),
                ),
                SizedBox(height: 15),
                Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: TextField(
                    onChanged: (value){
                      print("Searching : $value");
                    },
                    decoration: InputDecoration(
                      hintText: "Search...",
                      hintStyle: TextStyle(
                        color: Colors.grey,
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: Colors.indigo.shade400,
                      ),
                      border : InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 13
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
          Expanded(
              child: SingleChildScrollView(
                child: Padding(
                    padding: EdgeInsets.all(20),
                  child : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 250,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.indigo.shade100,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 8,
                              offset: Offset(0,4),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset("assets/images/yoga4.png",
                            width: double.infinity,
                            height: 155,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Yoga Kriya's",
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey.shade900,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              print("See all clicked");
                            },
                            child: Text(
                              "See All",
                              style: TextStyle(
                                color: Colors.indigo.shade400,
                              ),
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 20),
                      SizedBox(
                        height: 205,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: yogaList.length,
                          itemBuilder: (context, index) {
                            return Container(
                              width: 145,
                              margin: EdgeInsets.only(
                                right: 24,
                              ),
                              decoration: BoxDecoration(
                                color: index == 0 ? Colors.orange.shade100
                                    : index == 1 ? Colors.indigo.shade100
                                    : Colors.pink.shade100,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.only(topLeft: Radius.circular(18),
                                    topRight: Radius.circular(18)),

                                    child: Image.asset(
                                      yogaList[index]["image"]!,
                                      width: 145,
                                      height: 135,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 10),
                                    child: Text(
                                      yogaList[index]["name"]!,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 8),
                                    child: Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            print("${yogaList[index]["name"]} started",);
                                          },
                                          child: Container(
                                            width: 28,
                                              height: 28,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Colors.indigo.shade400
                                              ),
                                            child: Icon(
                                              Icons.play_arrow_rounded,
                                              color: Colors.white,
                                              size: 18,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          yogaList[index]["time"]!,
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              )
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 30),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                        child: Row(
                          children: [
                            Container(
                              width: 45,
                              height: 45,

                              decoration: BoxDecoration(
                                color: const Color(0xffE4E7FF),
                                borderRadius:
                                BorderRadius.circular(14),
                              ),

                              child: const Icon(
                                Icons.self_improvement,
                                color: Color(0xff6674E8),
                                size: 30,
                              ),
                            ),

                            const SizedBox(width: 15),

                            const Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Daily Yoga",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),

                                  SizedBox(height: 4),

                                  Text(
                                    "Take a few minutes for yourself today.",
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: Color(0xff6674E8),
                            ),
                          ],
                        ),
                    ),
                      const SizedBox(height: 15),
                      ],
                  )
                ),
              )
          )
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,

        selectedItemColor: Colors.indigo,

        unselectedItemColor: Colors.grey,

        type: BottomNavigationBarType.fixed,

        onTap: (index) {

          setState(() {
            selectedIndex = index;
          });

          print("Bottom navigation index: $index");
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_outlined),
            activeIcon: Icon(Icons.calendar_today),
            label: "Classes",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: "Profile",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: "Favorite",
          ),
        ],
      ),
    );
  }
}
