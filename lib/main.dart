import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:get/get.dart';
import 'package:med_alarm/controllers/alarm_controller.dart';
import 'package:med_alarm/screens/home_screen.dart';
import 'package:med_alarm/services/notification_service.dart';


void main() async{

  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  var box = await Hive.openBox('myBox');

  final notificationService = NotificationService();
  await notificationService.init();

  Get.put(AlarmController());
  
  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),

    );
  }
}
