import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/User/user_controller.dart';

// ignore: must_be_immutable
class Verifyemail_screen extends StatefulWidget {
  Verifyemail_screen({super.key});

  @override
  State<Verifyemail_screen> createState() => _Verifyemail_screenState();
}

class _Verifyemail_screenState extends State<Verifyemail_screen> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController phonecontroller = TextEditingController();

  String? Email = FirebaseAuth.instance.currentUser!.email;
  List emailkeys = [
    '@gmail.com',
    '@yahoo.com',
    '@hotmail.com',
    '@outlook.com',
    '@icloud.com'
  ];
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
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        height: 35,
        width: screensize.width,
        margin: EdgeInsets.only(left: 10, right: 10),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: emailkeys.length,
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.only(right: 10),
            child: TextButton(
              style: TextButton.styleFrom(
                  shape: RoundedRectangleBorder(side: BorderSide())),
              onPressed: () {
                if (!emailcontroller.text.contains('@'))
                  emailcontroller.text =
                      emailcontroller.text + emailkeys[index];
              },
              child: Text(emailkeys[index],
                  style: TextStyle(fontSize: textsmallfont)),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10, left: 10),
            child: ListTile(
              title: Text('Enter email address',
                  style: TextStyle(fontSize: textlargefont)),
              subtitle: Text(
                  '\nWe\'ll email you a code to verify your updated email address.',
                  style: TextStyle(fontSize: textmiddlefont)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Column(
              children: [
                Custom_filed(fieldmodel(
                    hinttext: 'Email address',
                    controller: emailcontroller,
                    texttype: TextInputType.emailAddress,
                    actiontype: TextInputAction.done,
                    onSubmit: (x) {},
                    autofocus: true)),
                if (emailcontroller.text != Email &&
                    emailcontroller.text.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      children: [
                        Icon(Icons.warning_amber_rounded,
                            color: Colors.red, size: iconsize - 10),
                        Text(' Email address isn\'t correct email',
                            style: TextStyle(
                                color: Colors.red,
                                fontSize: textsmallfont,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 25),
            child: Column(
              children: [
                button("Delete", emailcontroller),
              ],
            ),
          )
        ],
      ),
    );
  }

  button(String text, TextEditingController controller) {
    Size screensize = MediaQuery.of(context).size;
    return TextButton(
      onPressed: () {
        if ((controller.text.isEmpty) || (emailcontroller.text != Email)) {
        } else {
          showDialog(
            barrierDismissible: false,
            context: context,
            builder: (context) => AlertDialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              title: Column(
                children: [
                  Text('Are you sure you want Delete !',
                      style: TextStyle(
                          color: Colors.grey,
                          fontSize: middletext(screensize.height))),
                  Text(
                      FirebaseAuth.instance.currentUser!.displayName != '' &&
                              FirebaseAuth.instance.currentUser!.displayName !=
                                  null
                          ? '${FirebaseAuth.instance.currentUser!.displayName}?'
                          : '${FirebaseAuth.instance.currentUser!.email}?',
                      style: TextStyle(fontSize: middletext(screensize.height)))
                ],
              ),
              actionsPadding: EdgeInsets.zero,
              actions: [
                Divider(color: Colors.grey),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('Cancel',
                          style: TextStyle(
                              color: Colors.grey,
                              fontSize: middletext(screensize.height))),
                    ),
                    TextButton(
                      onPressed: () async {
                        Navigator.pop(context);
                        usercontroller().deleteaccount(context);
                      },
                      child: Text('Delete account',
                          style: TextStyle(
                              color: Colors.red,
                              fontSize: middletext(screensize.height))),
                    ),
                  ],
                ),
              ],
            ),
          );
        }
      },
      child: Text(text,
          style: TextStyle(
              color: controller.text.isNotEmpty && emailcontroller.text == Email
                  ? Colors.white
                  : Colors.grey,
              fontSize: middletext(screensize.height))),
      style: TextButton.styleFrom(
          elevation: 3.0,
          fixedSize: Size(MediaQuery.of(context).size.width / 1.2, 55),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
    );
  }
}
