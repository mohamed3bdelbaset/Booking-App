import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';

class Security_screen extends StatefulWidget {
  const Security_screen({super.key});

  @override
  State<Security_screen> createState() => _Security_screenState();
}

class _Security_screenState extends State<Security_screen> {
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
        title: Text('Seurity', style: TextStyle(fontSize: textlargefont)),
      ),
    );
  }
}
