import 'package:hive_flutter/hive_flutter.dart';

class AlarmDatabase{

  List<List<dynamic>> alarms = [];

  final Box _myBox = Hive.box("myBox");


  void createInitialData(){

    alarms = [
      ["Aderall", 20, 00]
    ];
    updateDatabase();
  }

  void loadData() {
    final dynamic data = _myBox.get("MYALARMS");

    if (data is List) {
      alarms = data
          .where((e) => e is List)
          .map((e) => List<dynamic>.from(e))
          .toList();
    } else {
      alarms = [];
    }
  }


  void updateDatabase(){
    _myBox.put("MYALARMS", alarms);
  }
}