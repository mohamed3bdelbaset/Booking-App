import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_screen/report_screen.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/User/User_view/login_screen.dart';
import 'package:second_project/User/user_controller.dart';
import 'package:second_project/User/User_view/birthday_screen.dart';

class Signup_screen extends StatefulWidget {
  const Signup_screen({super.key});

  @override
  State<Signup_screen> createState() => _Signup_screenState();
}

class _Signup_screenState extends State<Signup_screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.close, size: context.iconsize),
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (context) => Report_screen())),
            icon: Icon(Icons.help_outline, size: context.iconsize),
          )
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        height: context.ScreenHeight / 10,
        decoration: BoxDecoration(color: Theme.of(context).highlightColor),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Already have an account?',
              style: TextStyle(
                  color: Theme.of(context).textTheme.titleLarge!.color,
                  fontSize: context.MiddleFont),
            ),
            TextButton(
              onPressed: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => Login_screen())),
              child: Text(
                'Login in',
                style: TextStyle(
                    color: Colors.red,
                    fontSize: context.MiddleFont,
                    fontWeight: FontWeight.bold),
              ),
            )
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              '\nSign up for AceBus',
              style: TextStyle(
                  fontSize: context.LargeFont + 3, fontWeight: FontWeight.bold),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                textAlign: TextAlign.center,
                'Create a profile, follow other accounts, make your\nown Trips, and more',
                style:
                    TextStyle(color: Colors.grey, fontSize: context.MiddleFont),
              ),
            ),
            Padding(
                padding: const EdgeInsets.only(top: 20),
                child: TextButton(
                  style: TextButton.styleFrom(
                      backgroundColor: Colors.grey.shade700,
                      elevation: 3.0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      fixedSize: Size(context.ScreenWidth / 1.15, 60)),
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => Birthday_screen())),
                  child: Row(
                    children: [
                      Icon(Icons.person,
                          size: context.iconsize, color: Colors.white),
                      Padding(
                        padding: const EdgeInsets.only(left: 60),
                        child: Text(
                          '     Use phone or email',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: context.MiddleFont),
                        ),
                      )
                    ],
                  ),
                )),
            section(
                'Facebook',
                'Conttinue with Facebook',
                Icon(Icons.facebook,
                    size: context.iconsize + 5, color: Colors.blue),
                () => appsupported('Facebook')),
            section(
                'Apple',
                '    Conttinue with Apple',
                Icon(Icons.apple,
                    size: context.iconsize + 5, color: Colors.white),
                () => appsupported('Apple')),
            section(
                'Twitter',
                '   Conttinue with Twitter',
                sectionlogo('assets/twitter.png'),
                () => appsupported('Twitter')),
            section(
                'Google',
                '   Conttinue with Google',
                sectionlogo('assets/google.png'),
                () => usercontroller()
                    .signinwithGoogle(context)
                    .whenComplete(() => Navigator.pop(context))),
            Padding(
              padding: const EdgeInsets.only(
                  left: 40, right: 35, top: 50, bottom: 100),
              child: Text(
                textAlign: TextAlign.center,
                ' By continuing, you agree to our Terms of Service and acknowledge that you have read our Privacy Policy to learn how we collect, use, and share your data.',
                style: TextStyle(fontSize: context.SmallFont),
              ),
            )
          ],
        ),
      ),
    );
  }

  section(
      String appname, String data, Widget child, void Function()? onPressed) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: TextButton(
        style: TextButton.styleFrom(
            backgroundColor: Colors.grey.shade700,
            elevation: 3.0,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            fixedSize: Size(MediaQuery.of(context).size.width / 1.15, 60)),
        onPressed: onPressed,
        child: Row(
          children: [
            child,
            Padding(
              padding: const EdgeInsets.only(left: 60),
              child: Text(
                '$data',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: middletext(MediaQuery.of(context).size.height)),
              ),
            )
          ],
        ),
      ),
    );
  }

  sectionlogo(String url) {
    return Padding(
      padding: const EdgeInsets.only(left: 3),
      child: CircleAvatar(
          backgroundImage: AssetImage(url),
          foregroundColor: Colors.transparent,
          backgroundColor: Colors.transparent,
          maxRadius: 14,
          minRadius: 14),
    );
  }

  appsupported(String appname) {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => AlertDialog(
        elevation: 3.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Align(
          alignment: Alignment.center,
          child: Text('${appname} login isn\'t supported',
              style: TextStyle(
                  fontSize: largetext(MediaQuery.of(context).size.height))),
        ),
        contentPadding: EdgeInsets.only(left: 55, right: 55, top: 10),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
                'Please log in another way. If you can\'t \n           log in,recover your account.',
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: middletext(MediaQuery.of(context).size.height))),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Go back',
                  style: TextStyle(
                      color: Colors.grey[600],
                      fontSize:
                          middletext(MediaQuery.of(context).size.height))),
            )
          ],
        ),
      ),
    );
  }
}
