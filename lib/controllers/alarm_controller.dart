import 'package:get/get.dart';
import 'package:med_alarm/data/database.dart';

class AlarmController extends GetxController{
  final AlarmDatabase db = AlarmDatabase();

  RxList<List<dynamic>> alarms = <List<dynamic>>[].obs;


  @override
  void onInit(){
    super.onInit();
    loadAlarms();
  }

  void loadAlarms(){
    db.loadData();

    if(db.alarms.isEmpty){
      db.createInitialData();
    }

    alarms.value = List.from(db.alarms);
  }

  void addAlarm(String label, int hour, int min){
    alarms.add([label, hour, min]);
    saveAlarms();
  }

  void deleteAlarm(int index){
    alarms.removeAt(index);
    saveAlarms();
  }

  void saveAlarms(){
    db.alarms = alarms.toList();
    db.updateDatabase();
  }
}