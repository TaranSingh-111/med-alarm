import 'package:get/get.dart';
import 'package:med_alarm/data/database.dart';
import 'package:med_alarm/services/notification_service.dart';

class AlarmController extends GetxController{
  final AlarmDatabase db = AlarmDatabase();

  RxList<List<dynamic>> alarms = <List<dynamic>>[].obs;

  final NotificationService notificationService = NotificationService();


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
    final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    alarms.add([label, hour, min]);

    notificationService.scheduleAlarm(
      id: id,
      title: 'Alarm',
      body: label,
      hour: hour,
      minute: min,
    );

    saveAlarms();
  }

  void deleteAlarm(int index){
    final int id = alarms[index][3];

    notificationService.cancelAlarm(id);

    alarms.removeAt(index);
    saveAlarms();
  }

  void saveAlarms(){
    db.alarms = alarms.toList();
    db.updateDatabase();
  }
}