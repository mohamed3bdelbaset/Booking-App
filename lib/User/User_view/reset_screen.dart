import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/User/user_controller.dart';

class Reset_screen extends StatefulWidget {
  const Reset_screen({super.key});

  @override
  State<Reset_screen> createState() => _Reset_screenState();
}

class _Reset_screenState extends State<Reset_screen> {
  TextEditingController newpasswordcontroller = TextEditingController();
  TextEditingController confirmpasswordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double textsmallfont = smalltext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        iconTheme: IconThemeData(size: iconsize),
        centerTitle: true,
        title: Text('Reset', style: TextStyle(fontSize: textlargefont)),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(25, 0, 25, 10),
            child: Custom_filed(fieldmodel(
                hinttext: 'New Password',
                controller: newpasswordcontroller,
                texttype: TextInputType.visiblePassword,
                actiontype: TextInputAction.next,
                fieldtype: Fieldtype.password,
                issecure: true,
                onSubmit: (x) {})),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(25, 0, 25, 5),
            child: Custom_filed(fieldmodel(
                hinttext: 'Confirm Password',
                controller: confirmpasswordcontroller,
                texttype: TextInputType.visiblePassword,
                actiontype: TextInputAction.done,
                fieldtype: Fieldtype.password,
                issecure: true,
                onSubmit: (x) {})),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 25, bottom: 20),
            child: ListTile(
              title: Text(
                'Your password must have at least:',
                style: TextStyle(fontSize: textsmallfont),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '8 characters (20 max)',
                    style: TextStyle(
                        fontSize: textsmallfont,
                        color: newpasswordcontroller.text.length >= 8 &&
                                newpasswordcontroller.text.length <= 20
                            ? Colors.green
                            : Colors.grey),
                  ),
                  Text(
                    '© 1 letter and 1 number',
                    style: TextStyle(
                        fontSize: textsmallfont,
                        color: newpasswordcontroller.text
                                .contains(RegExp(r'[0-9]'))
                            ? Colors.green
                            : Colors.grey),
                  ),
                  Text(
                    '© 1 special character (Example: # ?! \$ & @)',
                    style: TextStyle(
                        fontSize: textsmallfont,
                        color: newpasswordcontroller.text
                                .contains(RegExp(r'[!@$$%^&*]'))
                            ? Colors.green
                            : Colors.grey),
                  )
                ],
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              if (filterpassword() == false) {
              } else if (newpasswordcontroller.text !=
                  confirmpasswordcontroller.text) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(
                  'Password dosn\'t match confirm password',
                  style: TextStyle(color: Colors.amber),
                )));
              } else if (newpasswordcontroller.text.length > 20) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(
                  '8 characters (20 max)',
                  style: TextStyle(color: Colors.amber),
                )));
              } else {
                usercontroller().resetpassword(newpasswordcontroller, context);
              }
            },
            child: Text(
              'Reset',
              style: TextStyle(
                  color: isempty() ? Colors.white : Colors.grey,
                  fontSize: textmiddlefont),
            ),
            style: TextButton.styleFrom(
                elevation: 3.0,
                fixedSize: Size(screensize.width / 1.2, 55),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10))),
          ),
        ],
      ),
    );
  }

  filterpassword() {
    if (newpasswordcontroller.text.length >= 8 &&
        newpasswordcontroller.text.length <= 20 &&
        newpasswordcontroller.text.contains(RegExp(r'[0-9]')) &&
        newpasswordcontroller.text.contains(RegExp(r'[!@$$%^&*]')))
      return true;
    else
      return false;
  }

  isempty() {
    if ((newpasswordcontroller.text.isNotEmpty ||
            confirmpasswordcontroller.text.isNotEmpty) &&
        filterpassword() == true)
      return true;
    else
      return false;
  }
}
