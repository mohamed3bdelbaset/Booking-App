import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/User/User_view/forgetpassword_screen.dart';
import 'package:second_project/User/user_controller.dart';

class Login_screen extends StatefulWidget {
  const Login_screen({super.key});

  @override
  State<Login_screen> createState() => _Login_screenState();
}

class _Login_screenState extends State<Login_screen> {
  TextEditingController Emailcontroller = TextEditingController();
  TextEditingController Passwordcontroller = TextEditingController();

  GlobalKey<FormState> emailkey = GlobalKey<FormState>();
  GlobalKey<FormState> passwordkey = GlobalKey<FormState>();

  GlobalKey<FormState> _formstate = GlobalKey<FormState>();

  bool login = false;
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.close, size: iconsize),
        ),
        centerTitle: true,
        title: Text(
          'Log in',
          style: TextStyle(fontSize: textlargefont),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            loginway(() => appsupported('Facebook'), 'Continue with Facebook',
                Color(0xff3a5999)),
            loginway(() {
              login = true;
              setState(() {});
              usercontroller().signinwithGoogle(context).whenComplete(() {
                login = false;
                setState(() {});
                Navigator.pop(context);
              });
            }, 'Continue with Google', Color(0xff4285f6)),
            loginway(() => appsupported('Apple'), 'Continue with Apple',
                Colors.transparent),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Text('OR', style: TextStyle(fontSize: textlargefont)),
            ),
            Form(
              key: _formstate,
              child: Column(
                children: [
                  ListTile(
                    title: Text('   Email',
                        style: TextStyle(fontSize: textlargefont)),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Custom_filed(fieldmodel(
                        hinttext: 'Enter your email',
                        controller: Emailcontroller,
                        texttype: TextInputType.emailAddress,
                        actiontype: TextInputAction.next,
                        onSubmit: (x) {},
                        key: emailkey)),
                  ),
                  ListTile(
                    title: Text('   Password',
                        style: TextStyle(fontSize: textlargefont)),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 8, 8, 23),
                    child: Custom_filed(fieldmodel(
                        hinttext: 'Enter your password',
                        controller: Passwordcontroller,
                        texttype: TextInputType.visiblePassword,
                        actiontype: TextInputAction.done,
                        fieldtype: Fieldtype.password,
                        issecure: true,
                        onSubmit: (x) {},
                        key: passwordkey)),
                  ),
                  TextButton(
                    onPressed: () async {
                      if (!_formstate.currentState!.validate()) {
                      } else {
                        login = true;
                        setState(() {});

                        usercontroller()
                            .signin(
                                Emailcontroller, Passwordcontroller, context)
                            .whenComplete(() {
                          if (FirebaseAuth.instance.currentUser != null)
                            Navigator.pop(context);
                          login = false;
                          setState(() {});
                        });
                      }
                    },
                    style: TextButton.styleFrom(
                        backgroundColor: Colors.blue.shade700,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        fixedSize: Size(
                            screensize.width / 1.3, screensize.height / 20)),
                    child: login
                        ? CircularProgressIndicator.adaptive(
                            backgroundColor: Colors.white)
                        : Text('Log in',
                            style: TextStyle(
                                color: Colors.white, fontSize: textmiddlefont)),
                  ),
                  TextButton(
                    onPressed: () => forgetdialog(),
                    child: Text('Forget your password',
                        style: TextStyle(
                            color:
                                Theme.of(context).textTheme.titleLarge!.color,
                            fontSize: textmiddlefont)),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  appsupported(String appname) {
    Size screensize = MediaQuery.of(context).size;
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => AlertDialog(
        elevation: 3.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Column(
          children: [
            Text('${appname} login isn\'t supported',
                style: TextStyle(fontSize: largetext(screensize.height))),
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Text(
                  'Please log in another way. If you can\'t \n           log in,recover your account.',
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: middletext(screensize.height))),
            ),
          ],
        ),
        actionsPadding: EdgeInsets.zero,
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            style: TextButton.styleFrom(
                fixedSize: Size(screensize.width, screensize.height / 22)),
            onPressed: () => Navigator.pop(context),
            child: Text('Go back',
                style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: middletext(MediaQuery.of(context).size.height))),
          )
        ],
      ),
    );
  }

  forgetdialog() {
    Size screensize = MediaQuery.of(context).size;
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => AlertDialog(
        insetPadding: EdgeInsets.symmetric(horizontal: screensize.width / 5.8),
        elevation: 3.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text('Reset Password with:',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: middletext(screensize.height) + 2)),
        actionsPadding: EdgeInsets.zero,
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          Divider(color: Colors.grey, height: 0),
          TextButton(
              style: TextButton.styleFrom(fixedSize: Size(screensize.width, 0)),
              onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (_) => Forgetpassword_screen(true))),
              child: Text('Phone number',
                  style: TextStyle(
                      color: Colors.blue,
                      fontSize: middletext(screensize.height)))),
          Divider(color: Colors.grey, height: 0),
          TextButton(
              style: TextButton.styleFrom(fixedSize: Size(screensize.width, 0)),
              onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (_) => Forgetpassword_screen(false))),
              child: Text('Email',
                  style: TextStyle(
                      color: Colors.blue,
                      fontSize: middletext(screensize.height)))),
          Divider(color: Colors.grey, height: 0),
          TextButton(
            style: TextButton.styleFrom(fixedSize: Size(screensize.width, 0)),
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: TextStyle(
                    color: Colors.blue,
                    fontSize: middletext(screensize.height),
                    fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }

  loginway(void Function()? onPressed, String name, Color color) {
    Size screensize = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
            backgroundColor: color,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(
                    color: name.contains('Apple')
                        ? Theme.of(context).dividerColor
                        : Colors.transparent)),
            fixedSize: Size(screensize.width / 1.3, screensize.height / 20)),
        child: Text(name,
            style: TextStyle(
                color: name.contains('Apple')
                    ? Theme.of(context).dividerColor
                    : Colors.white,
                fontSize: middletext(screensize.height))),
      ),
    );
  }
}
