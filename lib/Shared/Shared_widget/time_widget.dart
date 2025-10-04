import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';

// ignore: must_be_immutable
class Time_widget extends StatefulWidget {
  String data;
  TextEditingController controller;
  GlobalKey<FormState> keyname;
  Time_widget(this.data, this.controller, this.keyname, {super.key});

  @override
  State<Time_widget> createState() => _Time_widgetState();
}

class _Time_widgetState extends State<Time_widget> {
  int? time;
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    return TextButton(
      style: TextButton.styleFrom(fixedSize: Size(screensize.width / 2.12, 80)),
      onPressed: () {
        selecttime(widget.controller);
      },
      child: Custom_filed(fieldmodel(
        hinttext: widget.data,
        texttype: TextInputType.text,
        actiontype: TextInputAction.next,
        controller: widget.controller,
        key: widget.key,
        enabled: false,
        onSubmit: (x) {},
      )),
    );
  }

  Future selecttime(TextEditingController controller) async {
    TimeOfDay? travel =
        await showTimePicker(context: context, initialTime: TimeOfDay.now());
    setState(() {
      if (travel != null) {
        controller.text = travel.toString().substring(10, 15);
        if (int.parse(controller.text.substring(0, 2)) >= 12) {
          time = int.parse(controller.text.toString().substring(0, 2)) - 12;
          controller.text =
              time.toString() + travel.toString().substring(12, 15) + ' pm';
          if (controller.text.substring(0, 1) == '0')
            controller.text =
                '12' + travel.toString().substring(12, 15) + ' pm';
          if (controller.text.substring(0, 2) != '12' &&
              controller.text.substring(0, 2) != '11' &&
              controller.text.substring(0, 2) != '10') {
            controller.text = '0' + controller.text;
          }
        } else {
          if (controller.text.substring(0, 2) == '00') {
            controller.text =
                '12' + travel.toString().substring(12, 15) + ' am';
          } else
            controller.text = controller.text + ' am';
        }
      }
    });
  }
}
