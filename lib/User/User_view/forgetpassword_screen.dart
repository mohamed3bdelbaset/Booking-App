import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/country_widget.dart';
import 'package:second_project/Shared/Shared_screen/report_screen.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/User/user_controller.dart';

// ignore: must_be_immutable
class Forgetpassword_screen extends StatefulWidget {
  bool isphone;
  Forgetpassword_screen(this.isphone, {super.key});

  @override
  State<Forgetpassword_screen> createState() => _Forgetpassword_screenState();
}

class _Forgetpassword_screenState extends State<Forgetpassword_screen> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController phonecontroller = TextEditingController();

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
        centerTitle: true,
        title: Text('Reset', style: TextStyle(fontSize: textlargefont)),
        actions: [
          IconButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (context) => Report_screen())),
              icon: Icon(Icons.help_outline, size: iconsize))
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: widget.isphone == false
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
                        shape: RoundedRectangleBorder(
                            side: BorderSide(
                                color: Theme.of(context).dividerColor))),
                    onPressed: () {
                      if (!emailcontroller.text.contains('@'))
                        emailcontroller.text =
                            emailcontroller.text + emailkeys[index];
                    },
                    child: Text(emailkeys[index],
                        style: TextStyle(
                            color: Theme.of(context).dividerColor,
                            fontSize: textsmallfont)),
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
                  widget.isphone == true
                      ? 'Enter your phone number.'
                      : 'Forget password',
                  style: TextStyle(fontSize: textlargefont)),
              subtitle: Text(
                widget.isphone == true
                    ? '\nWe\'ll send a code to your phone'
                    : '\nWe\'ll send email you a code to reset your password',
                style: TextStyle(fontSize: textmiddlefont),
              ),
            ),
          ),
          widget.isphone == true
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
                    ],
                  ),
                ),
          Padding(
            padding: const EdgeInsets.only(top: 25),
            child: Column(
              children: [
                widget.isphone
                    ? button('Send code', phonecontroller)
                    : button("Reset", emailcontroller),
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
        if (controller.text.isEmpty || widget.isphone == true) {
        } else {
          usercontroller().forgetpassword(controller, context);
        }
      },
      child: Text(
        text,
        style: TextStyle(
            color: controller.text.isNotEmpty ? Colors.white : Colors.grey,
            fontSize: middletext(MediaQuery.of(context).size.height)),
      ),
      style: TextButton.styleFrom(
          backgroundColor: Colors.grey.shade700,
          elevation: 3.0,
          fixedSize: Size(MediaQuery.of(context).size.width / 1.2, 55),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
    );
  }
}
