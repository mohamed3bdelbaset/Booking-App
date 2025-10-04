// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';

class Settings_screen extends StatefulWidget {
  const Settings_screen({super.key});

  @override
  State<Settings_screen> createState() => _Settings_screenState();
}

class _Settings_screenState extends State<Settings_screen> {
  List<Map<String, dynamic>> sections = [
    {'data': 'Account', 'icon': Icons.person, 'route': 'account'},
    {'data': 'Privacy', 'icon': Icons.lock, 'route': 'Privacy'},
    {'data': 'Security', 'icon': Icons.security, 'route': 'Security'},
    {
      'data': 'Notification',
      'icon': Icons.notifications,
      'route': 'Notification'
    },
    {'data': 'Language', 'icon': Icons.language, 'route': 'Language'},
    {'data': 'Display', 'icon': Icons.dark_mode, 'route': 'Display'},
    {'data': 'Report a problem', 'icon': Icons.flag, 'route': 'Report'},
    {'data': 'Support', 'icon': Icons.chat, 'route': 'support'},
    {'data': 'About', 'icon': Icons.help_outline, 'route': 'about'},
  ];
  @override
  Widget build(BuildContext context) {
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => <Widget>[
          SliverAppBar(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            expandedHeight: 100,
            elevation: 0.0,
            floating: true,
            pinned: true,
            iconTheme: IconThemeData(size: iconsize + 5),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: false,
              title: Text('Settings and privacy',
                  style: TextStyle(
                      color:
                          Theme.of(context).appBarTheme.titleTextStyle!.color,
                      fontSize: textlargefont)),
            ),
          )
        ],
        body: ListView(
          children: [
            title('Account'),
            sectioncontainer(0, 4),
            title('Content & Display'),
            sectioncontainer(4, 6),
            title('Support & About'),
            sectioncontainer(6, sections.length),
          ],
        ),
      ),
    );
  }

  title(String data) {
    return ListTile(
        title: Text(data,
            style: TextStyle(
                fontSize: middletext(MediaQuery.of(context).size.height))));
  }

  sectioncontainer(int start, int end) {
    return Column(
      children: [
        for (int i = start; i < end; i++)
          ListTile(
            onTap: () => Navigator.pushNamed(context, sections[i]['route']),
            leading: Icon(sections[i]['icon'],
                size: largetext(MediaQuery.of(context).size.height)),
            title: Text(sections[i]['data'],
                style: TextStyle(
                    fontSize: middletext(MediaQuery.of(context).size.height))),
            trailing: Icon(Icons.arrow_forward_ios,
                size: largetext(MediaQuery.of(context).size.height)),
          )
      ],
    );
  }
}
