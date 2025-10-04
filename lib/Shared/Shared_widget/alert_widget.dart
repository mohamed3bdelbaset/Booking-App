import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';

//The message that appears after completing some operations like (add ticket,trip and edit )

alert_widget(String text, IconData icon, BuildContext context) {
  Size screensize = MediaQuery.of(context).size;
  double textmiddlefont = middletext(MediaQuery.of(context).size.height);
  double iconsize = iconSize(MediaQuery.of(context).size.height);
  var brightness = MediaQuery.of(context).platformBrightness;
  Color Customcolor = brightness == Brightness.dark
      ? Colors.grey.shade900
      : Colors.grey.shade600;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: Colors.transparent,
      elevation: 0.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      content: Container(
        height: screensize.height / 18,
        width: screensize.width / 1.05,
        padding: EdgeInsets.only(left: 15, right: 15),
        decoration: BoxDecoration(
            color: Customcolor, borderRadius: BorderRadius.circular(10)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: iconsize),
            Flexible(
              child: ListTile(
                title: Padding(
                  padding: const EdgeInsets.only(bottom: 5.0),
                  child: Text('${text}',
                      textAlign: TextAlign.left,
                      style: TextStyle(
                          color: Colors.white, fontSize: textmiddlefont)),
                ),
              ),
            )
          ],
        ),
      ),
    ),
  );
}
