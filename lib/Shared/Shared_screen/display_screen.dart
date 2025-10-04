import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Shared_themes/config.dart';

class Display_screen extends StatefulWidget {
  const Display_screen({super.key});

  @override
  State<Display_screen> createState() => _Display_screenState();
}

class _Display_screenState extends State<Display_screen> {
  String? mode;
  bool isdark = false;
  bool device = false;
  bool animated = true;
  bool captions = true;
  @override
  void initState() {
    get_mode();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double textsmallfont = smalltext(MediaQuery.of(context).size.height);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        iconTheme: IconThemeData(size: iconsize),
        centerTitle: true,
        title: Text('Display', style: TextStyle(fontSize: textlargefont)),
      ),
      body: ListView(
        children: [
          ListTile(
            title:
                Text('Appearance', style: TextStyle(fontSize: textmiddlefont)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Custom_Mode('light', false), Custom_Mode('dark', true)],
          ),
          ListTile(
            title: Text('Use device settings',
                style: TextStyle(fontSize: textmiddlefont)),
            trailing: SizedBox(
              width: 50,
              child: FlutterSwitch(
                height: 23,
                width: 50,
                activeColor: Color(0xff21d5ec),
                value: device,
                onToggle: (value) async {
                  SharedPreferences sharedPreferences =
                      await SharedPreferences.getInstance();
                  get_mode();
                  if (mode != 'system') {
                    sharedPreferences.setString('currentTheme', 'system');
                    device = value;
                    currentTheme.switchTheme('system');
                  } else {
                    sharedPreferences.setString('currentTheme', 'none');
                    device = value;
                    isdark = false;
                    currentTheme.switchTheme('light');
                  }
                  setState(() {});
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(
                'Match appearance to your device\'s Display & Brightness settings.\n',
                style: TextStyle(color: Colors.grey, fontSize: textsmallfont)),
          ),
          ListTile(
            title: Text('Accessibility',
                style: TextStyle(fontSize: textmiddlefont)),
          ),
          ListTile(
            title: Text('Animated thumbnail',
                style: TextStyle(fontSize: textmiddlefont)),
            trailing: SizedBox(
              width: 50,
              child: FlutterSwitch(
                height: 23,
                width: 50,
                activeColor: Color(0xff21d5ec),
                value: animated,
                onToggle: (value) {
                  animated = value;
                  setState(() {});
                },
              ),
            ),
          ),
          ListTile(
            title: Text('Captions', style: TextStyle(fontSize: textmiddlefont)),
            trailing: SizedBox(
              width: 50,
              child: FlutterSwitch(
                height: 23,
                width: 50,
                activeColor: Color(0xff21d5ec),
                value: captions,
                onToggle: (value) {
                  captions = value;
                  setState(() {});
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(
              'Posts you watch will show captions when available.\n',
              style: TextStyle(color: Colors.grey, fontSize: textsmallfont),
            ),
          )
        ],
      ),
    );
  }

  Future get_mode() async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    mode = shared.getString('currentTheme');
    final brightness = MediaQuery.of(context).platformBrightness;
    if (mode == 'system') {
      device = true;
      if (brightness == Brightness.dark) {
        isdark = true;
      }
    }
    setState(() {});
    print(mode);
  }

  Column Custom_Mode(String data, bool value) {
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    return Column(
      children: [
        Container(
          height: 145,
          width: 70,
          margin: EdgeInsets.all(15),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                  image: AssetImage('assets/$data.jpg'), fit: BoxFit.fill)),
        ),
        Text(
            data.replaceFirst(
                data.substring(0, 1), data.substring(0, 1).toUpperCase()),
            style: TextStyle(fontSize: textmiddlefont)),
        Radio(
          value: value,
          groupValue: isdark,
          activeColor: Color(0xffff365d),
          onChanged: (value) async {
            if (mode != 'system') {
              SharedPreferences sharedPreferences =
                  await SharedPreferences.getInstance();
              sharedPreferences.setString('currentTheme', data);
              isdark = value!;
              currentTheme.switchTheme(data);

              setState(() {});
            }
          },
        ),
      ],
    );
  }
}
