import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Shared_themes/config.dart';

class Notification_scrren extends StatefulWidget {
  const Notification_scrren({super.key});

  @override
  State<Notification_scrren> createState() => _Notification_scrrenState();
}

class _Notification_scrrenState extends State<Notification_scrren> {
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        iconTheme: IconThemeData(size: iconsize),
        centerTitle: true,
        title: Text('Notification Settings',
            style: TextStyle(fontSize: textlargefont)),
      ),
      body: ListView(
        children: [
          ListTile(
            onTap: () {},
            title: Text('in-app notifications',
                style: TextStyle(fontSize: textmiddlefont)),
            trailing: IconButton(
                onPressed: () =>
                    AwesomeNotifications().showNotificationConfigPage(),
                icon: Icon(Icons.arrow_forward_ios,
                    size: iconsize - 5, color: Colors.grey)),
          ),
          titlesection('Interactions'),
          subtitlesection(
            'Comments',
            FlutterSwitch(
              height: screensize.height / 37,
              width: screensize.width / 8.2,
              borderRadius: 15,
              toggleSize: iconsize - 8,
              activeColor: Color(0xff21d5ec),
              value: false,
              onToggle: (value) {},
            ),
          ),
          subtitlesection(
            'Expired',
            FlutterSwitch(
              height: screensize.height / 37,
              width: screensize.width / 8.2,
              borderRadius: 15,
              toggleSize: iconsize - 8,
              activeColor: Color(0xff21d5ec),
              value: expired,
              onToggle: (value) async {
                SharedPreferences shared =
                    await SharedPreferences.getInstance();
                shared.setBool('Expired', value);
                expired = value;
                setState(() {});
              },
            ),
          ),
          subtitlesection(
            'Discount',
            FlutterSwitch(
              height: screensize.height / 37,
              width: screensize.width / 8.2,
              borderRadius: 15,
              toggleSize: iconsize - 8,
              activeColor: Color(0xff21d5ec),
              value: false,
              onToggle: (value) {},
            ),
          ),
          subtitlesection(
            'New Booking',
            FlutterSwitch(
              height: screensize.height / 37,
              width: screensize.width / 8.2,
              borderRadius: 15,
              toggleSize: iconsize - 8,
              activeColor: Color(0xff21d5ec),
              value: booking,
              onToggle: (value) async {
                SharedPreferences shared =
                    await SharedPreferences.getInstance();
                shared.setBool('Booked', value);
                booking = value;
                setState(() {});
              },
            ),
          ),
          titlesection('trips suggestions'),
          subtitlesection(
            'Trips from accounts you follow',
            FlutterSwitch(
              height: screensize.height / 37,
              width: screensize.width / 8.2,
              borderRadius: 15,
              toggleSize: iconsize - 8,
              activeColor: Color(0xff21d5ec),
              value: false,
              onToggle: (value) {},
            ),
          ),
          subtitlesection(
            'Trips you migt like',
            FlutterSwitch(
              height: screensize.height / 37,
              width: screensize.width / 8.2,
              borderRadius: 15,
              toggleSize: iconsize - 8,
              activeColor: Color(0xff21d5ec),
              value: tripslike,
              onToggle: (value) async {
                SharedPreferences shared =
                    await SharedPreferences.getInstance();
                shared.setBool('Liked', value);
                tripslike = value;
                setState(() {});
              },
            ),
          ),
        ],
      ),
    );
  }

  titlesection(String data) {
    return ListTile(
      title: Text(data,
          style: TextStyle(
              color: Colors.grey,
              fontSize: smalltext(MediaQuery.of(context).size.height))),
    );
  }

  subtitlesection(String data, Widget isactive) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(data,
              style: TextStyle(
                  fontSize: middletext(MediaQuery.of(context).size.height))),
          isactive
        ],
      ),
    );
  }
}
