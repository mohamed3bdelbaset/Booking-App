// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
// import 'package:slide_digital_clock/slide_digital_clock.dart';

class Drawer_widget extends StatefulWidget {
  const Drawer_widget({super.key});

  @override
  State<Drawer_widget> createState() => _Drawer_widgetState();
}

class _Drawer_widgetState extends State<Drawer_widget> {
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    return Container(
      width: screensize.width / 1.2,
      decoration:
          BoxDecoration(color: Theme.of(context).scaffoldBackgroundColor),
      child: Column(
        children: <Widget>[
          // Padding(
          //   padding: const EdgeInsets.only(top: 60, bottom: 30),
          //   child: DigitalClock(
          //     digitAnimationStyle: Curves.elasticOut,
          //     is24HourTimeFormat: false,
          //     areaDecoration: BoxDecoration(color: Colors.transparent),
          //     hourMinuteDigitTextStyle:
          //         TextStyle(color: Colors.blueGrey, fontSize: 50),
          //     amPmDigitTextStyle: TextStyle(
          //         color: Colors.blueGrey, fontWeight: FontWeight.bold),
          //   ),
          // ),
          ListTile(
            title: Text(
                '${DateFormat('MMMM').format(DateTime(0, DateTime.now().month)).substring(0, 3)}',
                style: TextStyle(
                    color: Colors.red,
                    fontSize: textlargefont,
                    fontWeight: FontWeight.w500)),
            trailing: Text('Next 7 Days !',
                style: TextStyle(fontSize: textmiddlefont)),
          ),
          Container(
            height: screensize.height / 11,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              physics: ClampingScrollPhysics(),
              itemCount: 7,
              itemBuilder: (context, index) => Container(
                width: screensize.height / 11,
                margin: EdgeInsets.all(5),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('${DateTime.now().add(Duration(days: index + 1)).day}',
                        style: TextStyle(fontSize: textmiddlefont)),
                    Text(
                        '${DateFormat('EEEE').format(DateTime.now().add(Duration(days: index + 1))).substring(0, 3)}',
                        style: TextStyle(fontSize: textmiddlefont))
                  ],
                ),
              ),
            ),
          ),
          ListTile(
            title: Text('Today', style: TextStyle(fontSize: textlargefont)),
            trailing: Text(
                '${DateTime.now().toString().substring(0, 10)}   ${DateFormat('EEEE').format(DateTime.now())}',
                style: TextStyle(color: Colors.grey, fontSize: textlargefont)),
          ),
        ],
      ),
    );
  }
}
