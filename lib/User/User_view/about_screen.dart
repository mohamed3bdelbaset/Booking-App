import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';

class About_screen extends StatefulWidget {
  const About_screen({super.key});

  @override
  State<About_screen> createState() => _About_screenState();
}

class _About_screenState extends State<About_screen> {
  @override
  Widget build(BuildContext context) {
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0.0,
          title: Text(
            'About',
            style: TextStyle(fontSize: textlargefont),
          ),
          iconTheme: IconThemeData(size: iconsize)),
      body: ListView(
        children: [
          titlesection(Icons.comment_rounded, 'Community Guidelines', () {}),
          titlesection(Icons.home_repair_service, 'Terms of Service', () {}),
          titlesection(Icons.policy, 'Privacy Policy', () {}),
          titlesection(Icons.copyright, 'Copyright Policy', () {})
        ],
      ),
    );
  }

  titlesection(IconData icon, String data, void Function()? onTap) {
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
