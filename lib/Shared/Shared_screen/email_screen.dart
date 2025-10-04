import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Shared/Shared_widget/country_widget.dart';
import 'package:second_project/Shared/Shared_screen/report_screen.dart';
import 'package:second_project/Shared/Shared_widget/alert_widget.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/User/user_controller.dart';

class Email_screen extends StatefulWidget {
  const Email_screen({super.key});

  @override
  State<Email_screen> createState() => _Email_screenState();
}

class _Email_screenState extends State<Email_screen> {
  TextEditingController phonecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController confirmpasswordcontroller = TextEditingController();

  bool? isphonesave;
  bool? isemailsave;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0.0,
          iconTheme: IconThemeData(size: context.iconsize),
          centerTitle: true,
          title: Text('Sign up', style: TextStyle(fontSize: context.LargeFont)),
          actions: [
            IconButton(
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (context) => Report_screen())),
                icon: Icon(Icons.help_outline, size: context.iconsize))
          ],
          bottom: TabBar(
              tabs: [
                Tab(text: 'Phone'),
                Tab(text: 'Email / Username'),
              ],
              indicatorColor: Colors.black,
              padding: EdgeInsets.only(left: 30, right: 30)),
        ),
        body: TabBarView(children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 35),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Country_widget(),
                    Container(
                      width: forgetpassword_screenwidght(context.ScreenWidth),
                      child: Custom_filed(fieldmodel(
                        hinttext: 'Phone number',
                        controller: phonecontroller,
                        autofocus: true,
                        texttype: TextInputType.number,
                        onSubmit: (x) {},
                      )),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Row(
                  children: [
                    Radio(
                      value: true,
                      groupValue: isphonesave,
                      activeColor: Color(0xffff365d),
                      onChanged: (value) {
                        setState(() {
                          isphonesave = value;
                        });
                      },
                    ),
                    Container(
                      width: forgetpassword_screenwidght(context.ScreenWidth),
                      child: ListTile(
                        title: Text(
                            'Save login info on your iCloud devices to log in automatically next time.',
                            style: TextStyle(fontSize: context.SmallFont)),
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Column(
                  children: [
                    TextButton(
                      onPressed: () {
                        if (phonecontroller.text.isEmpty) {
                        } else {
                          alert_widget(
                              'Un Supported yet', Icons.error_outline, context);
                          // usercontroller.sendOtp(
                          //     context, countrycode + phonecontroller.text);
                        }
                      },
                      child: Text(
                        'Send code',
                        style: TextStyle(
                            color: phonecontroller.text.isEmpty
                                ? Colors.grey
                                : Colors.white,
                            fontSize: context.MiddleFont),
                      ),
                      style: TextButton.styleFrom(
                          elevation: 3.0,
                          backgroundColor: Colors.grey,
                          fixedSize: Size(context.ScreenWidth / 1.2, 55),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10))),
                    ),
                  ],
                ),
              )
            ],
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(35, 35, 35, 20),
                child: Custom_filed(fieldmodel(
                    hinttext: 'Email or username',
                    controller: emailcontroller,
                    texttype: TextInputType.emailAddress,
                    actiontype: TextInputAction.next,
                    onSubmit: (x) {},
                    autofocus: true)),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(35, 0, 35, 20),
                child: Custom_filed(fieldmodel(
                    hinttext: 'Password',
                    controller: passwordcontroller,
                    texttype: TextInputType.visiblePassword,
                    actiontype: TextInputAction.next,
                    fieldtype: Fieldtype.password,
                    issecure: true,
                    onSubmit: (x) {})),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(35, 0, 35, 0),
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
                padding: const EdgeInsets.only(left: 20),
                child: Row(
                  children: [
                    Radio(
                      value: true,
                      activeColor: Color(0xffff365d),
                      groupValue: isemailsave,
                      onChanged: (value) {
                        setState(() {
                          isemailsave = value;
                        });
                      },
                    ),
                    Container(
                      width:
                          forgetpassword_screenwidght(context.ScreenWidth + 10),
                      child: ListTile(
                        title: Text(
                            'Save login info on your iCloud devices to log in automatically next time.',
                            style: TextStyle(fontSize: context.SmallFont)),
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Column(
                  children: [
                    TextButton(
                      onPressed: () {
                        if (emailcontroller.text.isEmpty ||
                            passwordcontroller.text.isEmpty ||
                            confirmpasswordcontroller.text.isEmpty) {
                        } else if (passwordcontroller.text !=
                            confirmpasswordcontroller.text) {
                          alert_widget(
                              'Password dosn\'t match confirm password',
                              Icons.align_horizontal_left_sharp,
                              context);
                        } else {
                          usercontroller()
                              .signup(
                                  emailcontroller, passwordcontroller, context)
                              .whenComplete(() {
                            Navigator.pop(context);
                            Navigator.pop(context);
                            Navigator.pop(context);
                          });
                        }
                      },
                      child: Text(
                        'Sign up',
                        style: TextStyle(
                            color: (emailcontroller.text.isEmpty ||
                                    passwordcontroller.text.isEmpty ||
                                    confirmpasswordcontroller.text.isEmpty)
                                ? Colors.grey
                                : Colors.white,
                            fontSize: context.MiddleFont),
                      ),
                      style: TextButton.styleFrom(
                          elevation: 3.0,
                          fixedSize: Size(context.ScreenWidth / 1.2, 55),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10))),
                    ),
                  ],
                ),
              )
            ],
          )
        ]),
      ),
    );
  }
}
