import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:med_alarm/controllers/alarm_controller.dart';

class AddAlarmSheet extends StatefulWidget {
  const AddAlarmSheet({super.key});

  @override
  State<AddAlarmSheet> createState() => _AddAlarmSheetState();
}

class _AddAlarmSheetState extends State<AddAlarmSheet> {
  final AlarmController controller = Get.find();
  final TextEditingController nameController = TextEditingController();

  TimeOfDay selectedTime = TimeOfDay.now();

  void pickTime() async{
    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: selectedTime
    );

    if(time != null){
      setState(() {
        selectedTime = time;
      });
    }
  }

  void saveAlarm(){
    controller.addAlarm(
      nameController.text.isEmpty ? 'Alarm' : nameController.text,
      selectedTime.hour,
      selectedTime.minute
    );

    Get.back();
  }



  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Add Alarm',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
          ),
          const SizedBox(height: 16),

          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Alarm name',
              border: OutlineInputBorder()
            ),
          ),

          ElevatedButton(
            onPressed: pickTime,
            child:Text(
              'Select Time: ${selectedTime.format(context)}'
            )
          ),

          const SizedBox(height: 16),

          ElevatedButton(
            onPressed: saveAlarm,
            child: const Text('Save Alarm'),
          )
        ],
      ),
    );
  }
}
