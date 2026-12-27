import 'package:flutter_demo/user.dart' show User;
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper{
  Future<Database> intDatabase() async {
    String path = await getDatabasesPath();

    return openDatabase(
      join(path, "userinfo.db"),
      version: 2,

      onCreate: (db, version) async {
        await db.execute(
          "CREATE TABLE User ("
              "UserID INTEGER PRIMARY KEY AUTOINCREMENT,"
              "FullName VARCHAR(50),"
              "Email VARCHAR(40),"
              "Mobile INTEGER,"
              "DoB VARCHAR(100),"
              "City VARCHAR(100),"
              "Gender VARCHAR(50),"
              "Hobbies VARCHAR(100),"
              "Pass VARCHAR(100),"
              "ConfirmPass VARCHAR(100),"
              "isFav INTEGER DEFAULT 0"
              ")",
        );
      },

      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute(
            "ALTER TABLE User ADD COLUMN isFav INTEGER DEFAULT 0",
          );
        }
      },
    );
  }
  Future<int> insertUser(User user) async {
    Database db = await intDatabase();
    return db.insert("User", user.toMap());
  }

  Future<int> updateUser(User user) async {
    Database db = await intDatabase();
    return db.update("User", user.toMap(),where: "UserID=?",whereArgs: [user.UserID]);
  }

  Future<List<User>> getAllUser() async {
    List<User> userList = [];
    Database db = await intDatabase();
    List<Map<String, Object?>>  usersMap = await db.query("User");
    usersMap.forEach((element) {
      User user = User();
      user.UserID = int.parse(element["UserID"].toString());
      user.FullName = element["FullName"].toString();
      user.Email = element["Email"].toString();
      user.Mobile = int.parse(element["Mobile"].toString());
      user.DoB = element["DoB"].toString();
      user.Pass = element["Pass"].toString();
      user.ConfirmPass = element["ConfirmPass"].toString();
      user.City = element["City"].toString();
      user.Gender = element["Gender"].toString();
      user.Hobbies = element["Hobbies"].toString();
      user.isFav = element["isFav"].toString()=="1";
      userList.add(user);

    },);

    return userList;
  }
  Future<List<User>> getAllFavUser() async {
    List<User> userList = [];
    Database db = await intDatabase();
    List<Map<String, Object?>>  usersMap = await db.query("User",where: "isFav=?",whereArgs: [1]);
    usersMap.forEach((element) {
      User user = User();
      user.UserID = int.parse(element["UserID"].toString());
      user.FullName = element["FullName"].toString();
      user.Email = element["Email"].toString();
      user.Mobile = int.parse(element["Mobile"].toString());
      user.DoB = element["DoB"].toString();
      user.Pass = element["Pass"].toString();
      user.ConfirmPass = element["ConfirmPass"].toString();
      user.City = element["City"].toString();
      user.Gender = element["Gender"].toString();
      user.Hobbies = element["Hobbies"].toString();
      user.isFav = element["isFav"].toString()=="1";
      userList.add(user);

    },);

    return userList;
  }
  Future<void> setFav(int userID,bool isFv) async {
    Database db = await intDatabase();
    db.execute("UPDATE User set isFav=? WHERE UserID=?",[isFv,userID]);
  }

  Future<void> deleteUser(int userID) async {
    Database db = await intDatabase();
    db.delete("User",where: "UserID=?",whereArgs: [userID]);

  }
}
