import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';

class Support_screen extends StatefulWidget {
  const Support_screen({super.key});

  @override
  State<Support_screen> createState() => _Support_screenState();
}

class _Support_screenState extends State<Support_screen> {
  @override
  Widget build(BuildContext context) {
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        iconTheme: IconThemeData(size: iconsize),
        centerTitle: true,
        title: Text('Support', style: TextStyle(fontSize: textlargefont)),
      ),
      body: ListView(
        children: [
          section(Icons.help, 'Help Center', () {}),
          section(Icons.security, 'Safety Center', () {})
        ],
      ),
    );
  }

  section(IconData icon, String data, void Function()? onTap) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon,
          color: Colors.grey,
          size: iconSize(MediaQuery.of(context).size.height) - 5),
      title: Text(
        data,
        style:
            TextStyle(fontSize: middletext(MediaQuery.of(context).size.height)),
      ),
      trailing: Icon(Icons.arrow_forward_ios,
          size: iconSize(MediaQuery.of(context).size.height) - 8,
          color: Colors.grey),
    );
  }
}
