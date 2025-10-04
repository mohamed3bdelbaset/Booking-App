import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/User/User_view/login_screen.dart';
import 'package:second_project/User/User_view/signup_screen.dart';

class Introductory_screen extends StatefulWidget {
  const Introductory_screen({super.key});

  @override
  State<Introductory_screen> createState() => _Introductory_screenState();
}

class _Introductory_screenState extends State<Introductory_screen> {
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double textsmallfont = smalltext(MediaQuery.of(context).size.height);
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: responsiveIntroductory_screenheight(screensize.height),
          ),
          Column(
            children: [
              CircleAvatar(
                backgroundImage: AssetImage(
                  'assets/logo.jpg',
                ),
                maxRadius:
                    logoresponsiveIntroductory_screenheight(screensize.height),
                minRadius:
                    logoresponsiveIntroductory_screenheight(screensize.height),
              ),
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Welcome to AceBus',
                    style: TextStyle(
                        fontSize: textlargefont, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              TextButton(
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => Signup_screen())),
                  child: Text(
                    'Sign up',
                    style: TextStyle(
                        color: Colors.white, fontSize: textmiddlefont),
                  ),
                  style: TextButton.styleFrom(
                      backgroundColor: Colors.red,
                      fixedSize:
                          Size(screensize.width / 1.3, screensize.height / 18),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)))),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextButton(
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => Login_screen())),
                  child: Text(
                    'Log in',
                    style: TextStyle(fontSize: textmiddlefont),
                  ),
                  style: TextButton.styleFrom(
                      fixedSize:
                          Size(screensize.width / 1.3, screensize.height / 18),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                          side: BorderSide())),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 30, right: 30),
                child: Text(
                  textAlign: TextAlign.center,
                  'By continuing, you agree to AceBus Terms of Service and acknowledge you have read our Privacy Policy. Notice at collection',
                  style: TextStyle(fontSize: textsmallfont),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
