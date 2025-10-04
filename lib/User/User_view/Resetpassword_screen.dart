import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_screen/report_screen.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';

// ignore: must_be_immutable
class Resetpassword_screen extends StatefulWidget {
  TextEditingController email;
  Resetpassword_screen(this.email, {super.key});

  @override
  State<Resetpassword_screen> createState() => _Resetpassword_screenState();
}

class _Resetpassword_screenState extends State<Resetpassword_screen> {
  TextEditingController currantpasswordcontroller = TextEditingController();
  TextEditingController newpasswordcontroller = TextEditingController();
  TextEditingController confirmpasswordcontroller = TextEditingController();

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
        iconTheme: IconThemeData(size: iconsize),
        centerTitle: true,
        title:
            Text('Reset password', style: TextStyle(fontSize: textlargefont)),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Align(
            alignment: Alignment.center,
            child: Text('Email Sent ',
                style: TextStyle(
                    fontSize: textlargefont, fontWeight: FontWeight.bold)),
          ),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: '\nWe sent an email to\n',
              children: [
                TextSpan(
                    text: '"${widget.email.text}".',
                    style: TextStyle(
                        fontSize: textmiddlefont, fontWeight: FontWeight.w500)),
                TextSpan(
                    text:
                        ' If this email is connected to a AceBus account, you\'ll be able to \nreset your password.',
                    style: TextStyle(fontSize: textmiddlefont))
              ],
            ),
          ),
          Text(
              textAlign: TextAlign.center,
              '\nDidn\'t get the email? Try these tips from our',
              style: TextStyle(fontSize: textmiddlefont)),
          InkWell(
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (context) => Report_screen())),
            child: Text('Help Centre.\n',
                style: TextStyle(
                    fontSize: textmiddlefont, fontWeight: FontWeight.w500)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: TextButton(
                  style: TextButton.styleFrom(
                      backgroundColor: Colors.grey.shade300,
                      fixedSize:
                          Size(screensize.width / 4, screensize.height / 25),
                      elevation: 3.0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5))),
                  onPressed: () => Navigator.pop(context),
                  child: Text('Try again',
                      style: TextStyle(fontSize: textmiddlefont)),
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(
                    backgroundColor: Colors.red,
                    fixedSize:
                        Size(screensize.width / 4, screensize.height / 25),
                    elevation: 3.0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5))),
                onPressed: () {
                  for (int i = 0; i < 2; i++) Navigator.pop(context);
                },
                child: Text('Back to Login',
                    style: TextStyle(
                        color: Colors.white, fontSize: textmiddlefont)),
              )
            ],
          )
        ],
      ),
    );
  }
}
