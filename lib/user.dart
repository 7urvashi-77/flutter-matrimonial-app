class User {
  late int _UserID;
  late String _FullName;
  late String _Email;
  late int _Mobile;
  late String _DoB;
  late String _City;
  late String _Gender;
  late String _Hobbies;
  late String _Pass;
  late String _ConfirmPass;
  bool _isFav = false;


  bool get isFav => _isFav;

  set isFav(bool value) {
    _isFav = value;
  }

  int get UserID => _UserID;

  set UserID(int value) {
    _UserID = value;
  }

  String get FullName => _FullName;

  String get ConfirmPass => _ConfirmPass;

  set ConfirmPass(String value) {
    _ConfirmPass = value;
  }

  String get Pass => _Pass;

  set Pass(String value) {
    _Pass = value;
  }

  String get Hobbies => _Hobbies;

  set Hobbies(String value) {
    _Hobbies = value;
  }

  String get Gender => _Gender;

  set Gender(String value) {
    _Gender = value;
  }

  String get City => _City;

  set City(String value) {
    _City = value;
  }

  String get DoB => _DoB;

  set DoB(String value) {
    _DoB = value;
  }

  int get Mobile => _Mobile;

  set Mobile(int value) {
    _Mobile = value;
  }

  String get Email => _Email;

  set Email(String value) {
    _Email = value;
  }

  set FullName(String value) {
    _FullName = value;
  }


  @override
  String toString() {
    return 'User{_UserID: $_UserID, _FullName: $_FullName, _Email: $_Email, _Mobile: $_Mobile, _DoB: $_DoB, _City: $_City, _Gender: $_Gender, _Hobbies: $_Hobbies, _Pass: $_Pass, _ConfirmPass: $_ConfirmPass, _isFav: $_isFav}';
  }

  Map<String, dynamic> toMap() {
    return {
      'FullName': this._FullName,
      'Email': this._Email,
      'Mobile': this._Mobile,
      'DoB': this._DoB,
      'City': this._City,
      'Gender': this._Gender,
      'Hobbies': this._Hobbies,
      'Pass': this._Pass,
      'ConfirmPass': this._ConfirmPass,
      'isFav': this._isFav,
    };
  }

}