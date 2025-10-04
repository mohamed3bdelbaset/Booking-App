import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';

class Report_screen extends StatefulWidget {
  const Report_screen({super.key});

  @override
  State<Report_screen> createState() => _Report_screenState();
}

class _Report_screenState extends State<Report_screen> {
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
        title:
            Text('Report a problem', style: TextStyle(fontSize: textlargefont)),
      ),
    );
  }
}
