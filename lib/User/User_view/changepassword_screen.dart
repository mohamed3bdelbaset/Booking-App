import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/alert_widget.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/User/User_view/reset_screen.dart';

import '../../Shared/Shared_widget/country_widget.dart';

// ignore: must_be_immutable
class Changepassword_screen extends StatefulWidget {
  Changepassword_screen({super.key});

  @override
  State<Changepassword_screen> createState() => _Changepassword_screenState();
}

class _Changepassword_screenState extends State<Changepassword_screen> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController phonecontroller = TextEditingController();

  String? Email = FirebaseAuth.instance.currentUser!.email;
  bool isphone = true;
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
      floatingActionButton: !isphone
          ? Container(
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
            )
          : SizedBox(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10, left: 10),
            child: ListTile(
              title: Text(
                  isphone ? 'Enter phone number.' : 'Enter email address',
                  style: TextStyle(fontSize: textlargefont)),
              subtitle: Text(
                isphone
                    ? '\nWe\'ll need to verify your phone number before setting your password'
                    : '\nWe\'ll email you a code to verify your updated email address.',
                style: TextStyle(fontSize: textmiddlefont),
              ),
            ),
          ),
          isphone
              ? Padding(
                  padding: const EdgeInsets.only(top: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Country_widget(),
                      Container(
                        width: forgetpassword_screenwidght(screensize.width),
                        child: Custom_filed(fieldmodel(
                            hinttext: 'Phone number',
                            controller: phonecontroller,
                            autofocus: true,
                            texttype: TextInputType.number,
                            onSubmit: (x) {})),
                      ),
                    ],
                  ),
                )
              : Padding(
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
                              Text(
                                ' Email address isn\'t registered yet',
                                style: TextStyle(
                                    color: Colors.red,
                                    fontSize: textsmallfont,
                                    fontWeight: FontWeight.bold),
                              ),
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
                isphone
                    ? button('Send code', phonecontroller)
                    : button("Reset", emailcontroller),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                        isphone
                            ? 'Can\'t verify your phone?'
                            : 'Can\'t verify your email?',
                        style: TextStyle(fontSize: textmiddlefont)),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          isphone = !isphone;
                        });
                      },
                      child: Text(isphone ? ' Use email' : ' Use phone',
                          style: TextStyle(
                              color: Colors.red, fontSize: textmiddlefont)),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  button(String text, TextEditingController controller) {
    return TextButton(
      onPressed: () {
        if ((controller.text.isEmpty) ||
            (emailcontroller.text != Email && isphone == false)) {
        } else if (isphone == true ||
            controller.text == FirebaseAuth.instance.currentUser!.phoneNumber) {
          alert_widget('Un Supported yet', Icons.error_outline, context);
        } else {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => Reset_screen()));
        }
      },
      child: Text(
        text,
        style: TextStyle(
            color: (controller.text.isNotEmpty && isphone) ||
                    (controller.text.isNotEmpty &&
                        emailcontroller.text == Email)
                ? Colors.white
                : Colors.grey,
            fontSize: middletext(MediaQuery.of(context).size.height)),
      ),
      style: TextButton.styleFrom(
          elevation: 3.0,
          fixedSize: Size(MediaQuery.of(context).size.width / 1.2, 55),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
    );
  }
}
