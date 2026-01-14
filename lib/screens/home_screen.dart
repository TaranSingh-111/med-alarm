import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:med_alarm/controllers/alarm_controller.dart';
import 'package:med_alarm/data/database.dart';
import 'package:med_alarm/util/new_alarm_sheet.dart';
import 'package:med_alarm/util/time_selector.dart';
import '../util/alarm_tile.dart';
import 'package:med_alarm/services/notification_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final controller = Get.find<AlarmController>();

  final _controller = TextEditingController();


  //adding task
  // void createNewAlarm(){
  //   showDialog(
  //       context: context,
  //       builder: (context){
  //         return DialogBox(
  //           controller: _controller,
  //           onSave: saveTask,
  //           onCancel: () => Navigator.of(context).pop(),
  //         );
  //       }
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[100],
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        elevation: 0,
        title: Text(
          'M E D  A L A R M S',
          style: GoogleFonts.montserrat(
              fontWeight: FontWeight.w500
          ),
        ),
        centerTitle: true,
      ),

      //add task button
      floatingActionButton: FloatingActionButton(
        onPressed:() {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20))
            ),
            builder: (_) => const AddAlarmSheet()
          );
          //NotificationService().scheduleAfterSeconds();
        } ,

        backgroundColor: Colors.green,
        child: Icon(Icons.add),
      ),

      body: Obx(
          () => ListView.builder(
            itemCount: controller.alarms.length,
            itemBuilder: (context, index) {
              final alarm = controller.alarms[index];

              return AlarmTile(
                medName: alarm[0],
                hour: alarm[1].toString().padLeft(2, '0'),
                min: alarm[2].toString().padLeft(2, '0'),
                onDelete: (context) => controller.deleteAlarm(index)
              );
            },
          )
      )
    );
  }
}
