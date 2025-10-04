import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';

class Privacy_screen extends StatefulWidget {
  const Privacy_screen({super.key});

  @override
  State<Privacy_screen> createState() => _Privacy_screenState();
}

class _Privacy_screenState extends State<Privacy_screen> {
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
        title: Text('Privacy', style: TextStyle(fontSize: textlargefont)),
      ),
    );
  }
}
