import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_screen/Introductory_screen.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Shared/Shared_widget/profile_picture.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/User/User_view/login_screen.dart';
import 'package:second_project/User/User_view/signup_screen.dart';
import 'package:second_project/User/user_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class previouslogin_screen extends StatefulWidget {
  const previouslogin_screen({super.key});

  @override
  State<previouslogin_screen> createState() => _previouslogin_screenState();
}

class _previouslogin_screenState extends State<previouslogin_screen> {
  bool login = false;

  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () => showModalBottomSheet(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              context: context,
              builder: (context) => Container(
                height: screensize.height / 3.5,
                child: Column(
                  children: [
                    ListTile(
                        leading: IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: Icon(Icons.arrow_back_ios, size: iconsize))),
                    Text('${previousname}\n',
                        style: TextStyle(fontSize: textlargefont)),
                    TextButton(
                      style: TextButton.styleFrom(
                          alignment: Alignment.centerLeft,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          fixedSize: Size(
                              screensize.width / 1.1, screensize.height / 18),
                          backgroundColor: Colors.grey[400]),
                      onPressed: () => removeexsist(),
                      child: Text('  Remove profile',
                          style: TextStyle(
                              color: Colors.red, fontSize: textlargefont - 2)),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Padding(
                        padding:
                            const EdgeInsets.only(left: 20, top: 8, right: 20),
                        child: RichText(
                          text: TextSpan(
                            text: 'Learn more',
                            style: TextStyle(
                                color: Colors.blue[700],
                                fontSize: textmiddlefont),
                            children: [
                              TextSpan(
                                text:
                                    ' about why you see this profile and what it means to remove it.',
                                style: TextStyle(fontSize: textmiddlefont),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            icon: Icon(Icons.settings, size: iconsize),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Align(
              alignment: Alignment.center,
              child: InkWell(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  login = true;
                  setState(() {});
                  SharedPreferences shared =
                      await SharedPreferences.getInstance();
                  List<String> info = shared.getStringList('logininfo')!;
                  usercontroller().signin(TextEditingController(text: info[0]),
                      TextEditingController(text: info[1]), context);
                },
                child: Container(
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: Theme.of(context).highlightColor, width: 8)),
                  margin: EdgeInsets.only(bottom: iconsize, top: iconsize * 6),
                  child: Profile_picture(
                    signin: true,
                    false,
                    screensize.height / 5.8,
                    screensize.height / 5.8,
                    picture: previouspicture,
                  ),
                ),
              ),
            ),
            Text('${previousname}', style: TextStyle(fontSize: textlargefont)),
            Padding(
              padding: const EdgeInsets.only(bottom: 8, top: 80),
              child: TextButton(
                style: TextButton.styleFrom(
                    backgroundColor: Color(0xff4285f6),
                    fixedSize: Size(screensize.width / 1.2, 60),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10))),
                onPressed: () async {
                  login = true;
                  setState(() {});
                  SharedPreferences shared =
                      await SharedPreferences.getInstance();
                  List<String> info = shared.getStringList('logininfo')!;
                  usercontroller().signin(TextEditingController(text: info[0]),
                      TextEditingController(text: info[1]), context);
                },
                child: login
                    ? CircularProgressIndicator.adaptive(
                        backgroundColor: Colors.white)
                    : Text('Log in',
                        style: TextStyle(
                            color: Colors.white, fontSize: textmiddlefont)),
              ),
            ),
            TextButton(
              style: TextButton.styleFrom(
                  fixedSize: Size(screensize.width / 1.2, 60),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(color: Theme.of(context).dividerColor))),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => Login_screen()));
              },
              child: Text('Log into anther account',
                  style: TextStyle(fontSize: textmiddlefont)),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 80),
              child: TextButton(
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (context) => Signup_screen())),
                child: Text('Create new account',
                    style: TextStyle(fontSize: textmiddlefont)),
              ),
            ),
            Text('AceBus\n', style: TextStyle(fontSize: textlargefont))
          ],
        ),
      ),
    );
  }

  removeexsist() {
    Size screensize = MediaQuery.of(context).size;
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    Navigator.pop(context);
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => AlertDialog(
        insetPadding: EdgeInsets.symmetric(horizontal: screensize.width / 5.8),
        elevation: 3.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        title: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: Text(
                'Remove ${previousname}?',
                style: TextStyle(fontSize: textmiddlefont + 2),
              ),
            ),
            Text(
                textAlign: TextAlign.center,
                'You\'ll need enter your email and password the next time you log in.',
                style: TextStyle(fontSize: textmiddlefont))
          ],
        ),
        actionsPadding: EdgeInsets.zero,
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            style: TextButton.styleFrom(
                fixedSize:
                    Size(screensize.width / 3.4, screensize.height / 22)),
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: TextStyle(fontSize: textmiddlefont)),
          ),
          TextButton(
            style: TextButton.styleFrom(
                fixedSize:
                    Size(screensize.width / 3.4, screensize.height / 22)),
            onPressed: () async {
              SharedPreferences shared = await SharedPreferences.getInstance();
              shared.remove('logininfo').whenComplete(() {
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (context) => Introductory_screen()),
                    (route) => false);
              });
            },
            child: Text('Remove',
                style: TextStyle(color: Colors.red, fontSize: textmiddlefont)),
          )
        ],
      ),
    );
  }
}
