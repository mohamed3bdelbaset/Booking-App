import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/User/User_view/signup_screen.dart';
import 'package:second_project/Shared/Shared_screen/email_screen.dart';

class Birthday_screen extends StatefulWidget {
  const Birthday_screen({super.key});

  @override
  State<Birthday_screen> createState() => _Birthday_screenState();
}

class _Birthday_screenState extends State<Birthday_screen> {
  TextEditingController birthdaycontroller = TextEditingController();
  Color font = Colors.grey;
  @override
  Widget build(BuildContext context) {
    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            elevation: 3.0,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            title: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 5.0),
                  child: Text(
                      textAlign: TextAlign.center,
                      'Add birthday to use AceBus',
                      style: TextStyle(fontSize: context.LargeFont)),
                ),
                Text(
                    textAlign: TextAlign.center,
                    'This is required while experience the use AceBus.',
                    style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: context.MiddleFont)),
              ],
            ),
            actionsPadding: EdgeInsets.zero,
            actionsAlignment: MainAxisAlignment.spaceAround,
            actions: [
              TextButton(
                  style: TextButton.styleFrom(
                      fixedSize: Size(context.ScreenWidth / 2.8,
                          context.ScreenHeight / 22)),
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  child: Text('Go back',
                      style: TextStyle(
                          color: Colors.grey, fontSize: context.MiddleFont))),
              TextButton(
                style: TextButton.styleFrom(
                    fixedSize: Size(
                        context.ScreenWidth / 2.8, context.ScreenHeight / 22)),
                onPressed: () => Navigator.pop(context),
                child: Text('Add birthday',
                    style: TextStyle(fontSize: context.MiddleFont)),
              )
            ],
          ),
        );
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('Sign up', style: TextStyle(fontSize: context.LargeFont)),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 15, 40, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: context.ScreenWidth / 1.5,
                      child: ListTile(
                        title: Text('When\'s your birthday?',
                            style: TextStyle(fontSize: context.LargeFont)),
                        subtitle: Text(
                            '\n Your birthday won\'t be shown publicly',
                            style: TextStyle(fontSize: context.MiddleFont)),
                      ),
                    ),
                    Container(
                      height: context.ScreenWidth / 6,
                      width: context.ScreenWidth / 6,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage('assets/birthday.png'),
                              fit: BoxFit.fill)),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(35, 30, 35, 20),
                child: Custom_filed(fieldmodel(
                    hinttext: 'Birthday',
                    controller: birthdaycontroller,
                    enabled: false,
                    onSubmit: (x) {})),
              ),
              Column(
                children: [
                  TextButton(
                    onPressed: () {
                      if (birthdaycontroller.text.isNotEmpty &&
                          checkage() >= 18) {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (_) => Email_screen()));
                      } else {
                        showDialog(
                          barrierDismissible: false,
                          context: context,
                          builder: (context) => AlertDialog(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15)),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Sorry, looks like you\'re not eligible for AceBus... But thanks for checking us out\n',
                                  style:
                                      TextStyle(fontSize: context.MiddleFont),
                                ),
                                Divider(color: Colors.grey),
                                TextButton(
                                  style: TextButton.styleFrom(
                                      fixedSize: Size(context.ScreenWidth, 20)),
                                  onPressed: () {
                                    Navigator.pop(context);
                                    Navigator.pop(context);
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Signup_screen(),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    'Ok',
                                    style:
                                        TextStyle(fontSize: context.MiddleFont),
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      }
                    },
                    child: Text(
                      'Next',
                      style:
                          TextStyle(color: font, fontSize: context.MiddleFont),
                    ),
                    style: TextButton.styleFrom(
                        elevation: 3.0,
                        backgroundColor: Colors.grey,
                        fixedSize: Size(context.ScreenWidth / 1.2, 55),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10))),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 40, right: 40, top: 10),
                    child: Text(
                      'If this date is correct, tap "Next".If needed, you can edit the date before continuing',
                      style: TextStyle(
                          fontSize: context.SmallFont, color: Colors.grey[600]),
                    ),
                  ),
                  Container(
                    height: context.ScreenHeight / 4.5,
                    margin: EdgeInsets.only(
                        top: birthday_screendate(context.ScreenHeight)),
                    child: CupertinoDatePicker(
                      minimumDate: DateTime(1950),
                      maximumDate: DateTime.now().add(
                          Duration(minutes: 30 - DateTime.now().minute % 30)),
                      mode: CupertinoDatePickerMode.date,
                      dateOrder: DatePickerDateOrder.ymd,
                      onDateTimeChanged: (DateTime dateTime) {
                        birthdaycontroller.text =
                            dateTime.toString().substring(0, 10);
                        setState(() {
                          font = Colors.white;
                        });
                      },
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  checkage() {
    int age = int.parse(DateTime.now().year.toString()) -
        int.parse(birthdaycontroller.text.substring(0, 4));
    return age;
  }
}
