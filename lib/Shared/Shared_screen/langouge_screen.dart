import 'package:adaptive_action_sheet/adaptive_action_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';

class Language_screen extends StatefulWidget {
  const Language_screen({super.key});

  @override
  State<Language_screen> createState() => _Language_screenState();
}

class _Language_screenState extends State<Language_screen> {
  bool isactive = false;
  String langouge = 'English';
  @override
  Widget build(BuildContext context) {
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        iconTheme: IconThemeData(size: iconsize),
        centerTitle: true,
        title: Text('Language', style: TextStyle(fontSize: textlargefont)),
      ),
      body: ListView(
        children: [
          contantsecton(
            'App language',
            Text(
              '${langouge} >',
              style: TextStyle(
                  color: Colors.grey,
                  fontSize: middletext(MediaQuery.of(context).size.height)),
            ),
            'Select your default app language.',
            () => showAdaptiveActionSheet(
              androidBorderRadius: 12,
              context: context,
              title: Text('Change app langouge',
                  style:
                      TextStyle(color: Colors.grey, fontSize: textmiddlefont)),
              actions: <BottomSheetAction>[
                BottomSheetAction(
                  title: Text('Arabic',
                      style: TextStyle(
                          color: Colors.blue, fontSize: textlargefont)),
                  onPressed: (context) {
                    langouge = 'Arabic';
                    Navigator.pop(context);
                    setState(() {});
                  },
                ),
                BottomSheetAction(
                  title: Text('English',
                      style: TextStyle(
                          color: Colors.blue, fontSize: textlargefont)),
                  onPressed: (context) {
                    langouge = 'English';
                    Navigator.pop(context);
                    setState(() {});
                  },
                )
              ],
            ),
          ),
          contantsecton(
              'Preferred languages',
              Text(
                'English >',
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: middletext(MediaQuery.of(context).size.height)),
              ),
              'This will help us customize your viewing experience\n',
              () {}),
          ListTile(
            title: Text('Translations',
                style:
                    TextStyle(color: Colors.black, fontSize: textmiddlefont)),
          ),
          contantsecton(
              'Translation language',
              Text(
                'None >',
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: middletext(MediaQuery.of(context).size.height)),
              ),
              'Language you\'d like to have videos translated into',
              () {}),
          contantsecton(
              'Preferred languages',
              SizedBox(
                width: 50,
                child: FlutterSwitch(
                  height: 20,
                  width: 50,
                  activeColor: Color(0xff21d5ec),
                  value: isactive,
                  onToggle: (value) {
                    setState(() {
                      isactive = value;
                    });
                  },
                ),
              ),
              'When turned on, video descriptions and captions will be translated into your translation language, if available.\n',
              () {})
        ],
      ),
    );
  }

  contantsecton(String titledata, Widget child, String subtitledata,
      void Function()? onTap) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
            onTap: onTap,
            title: Text(
              titledata,
              style: TextStyle(
                  fontSize: middletext(MediaQuery.of(context).size.height)),
            ),
            trailing: child),
        Padding(
          padding: const EdgeInsets.only(left: 15),
          child: Text(subtitledata,
              style: TextStyle(
                  color: Colors.grey,
                  fontSize: smalltext(MediaQuery.of(context).size.height))),
        ),
      ],
    );
  }
}
