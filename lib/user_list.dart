import 'package:flutter/material.dart';
import 'package:flutter_demo/user.dart';

import 'dbHelper.dart';
import 'form_fields.dart';
import 'bottom_nav.dart';

class UserList extends StatefulWidget {
  bool fromFav;
   UserList({super.key,this.fromFav = false});

  @override
  State<UserList> createState() => _UserListState();
}

class _UserListState extends State<UserList> {
  DBHelper dbHelper = DBHelper();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade100,
      appBar: AppBar(
        title: Text( widget.fromFav ? "Favorite Users" : "User List",),
        backgroundColor: Colors.deepPurple.shade200,
      ),
      body: FutureBuilder<List<User>>(
          future: widget.fromFav?dbHelper.getAllFavUser():dbHelper.getAllUser(),
          builder: (context,snapshot) {
            if(snapshot.hasData){
              List<User> users = snapshot.data!;
              return ListView.builder(
                itemCount: users.length,
                  itemBuilder: (context, index){
                    return Card(
                      margin: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      elevation: 5,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),

                      child: Padding(
                        padding: EdgeInsets.all(12),

                        child: Row(
                          children: [

                            CircleAvatar(
                              radius: 30,
                              backgroundColor: Colors.deepPurple.shade100,
                              child: Icon(
                                Icons.person,
                                size: 35,
                                color: Colors.deepPurple.shade700,
                              ),
                            ),

                            SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  Text(
                                    users[index].FullName,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.deepPurple.shade900,
                                    ),
                                  ),

                                  SizedBox(height: 6),

                                  label(
                                    icon: Icons.location_city,
                                    txt: users[index].City,
                                  ),

                                  label(
                                    icon: Icons.phone,
                                    txt: users[index].Mobile.toString(),
                                  ),

                                  label(
                                    icon: Icons.email_outlined,
                                    txt: users[index].Email,
                                  ),
                                ],
                              ),
                            ),

                            Column(
                              children: [

                                IconButton(
                                  onPressed: () async {
                                    await dbHelper.setFav(
                                      users[index].UserID,
                                      !users[index].isFav,
                                    );

                                    setState(() {});
                                  },

                                  icon: Icon(
                                    users[index].isFav
                                        ? Icons.favorite
                                        : Icons.favorite_border,

                                    color: Colors.red,
                                    size: 28,
                                  ),
                                ),

                                IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => FormFields(
                                          user: users[index],
                                        ),
                                      ),
                                    ).then((value) {
                                      setState(() {});
                                    });
                                  },

                                  icon: Icon(
                                    Icons.edit,
                                    color: Colors.deepPurple,
                                  ),
                                ),

                                IconButton(
                                  onPressed: () async {
                                    await dbHelper.deleteUser(
                                      users[index].UserID,
                                    );

                                    setState(() {});
                                  },

                                  icon: Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }
              );
            }else{
              return Center(child: Text("No data found!!"),);
            }
          },
      ),
      bottomNavigationBar: BottomNav(
        selectedIndex: widget.fromFav ? 2 : 1,
      ),
    );
  }
  Widget label({
    required IconData icon,
    required String txt,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2),

      child: Row(
        children: [

          Icon(
            icon,
            size: 17,
            color: Colors.deepPurple.shade400,
          ),

          SizedBox(width: 7),

          Expanded(
            child: Text(
              txt,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
