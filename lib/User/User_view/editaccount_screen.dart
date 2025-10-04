import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';
import 'package:second_project/Shared/Shared_widget/profile_picture.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/User/user_controller.dart';

class Editaccount_screen extends StatefulWidget {
  const Editaccount_screen({super.key});

  @override
  State<Editaccount_screen> createState() => _Editaccount_screenState();
}

class _Editaccount_screenState extends State<Editaccount_screen> {
  TextEditingController usernamecontroller = TextEditingController();
  TextEditingController phonecontroller = TextEditingController();

  GlobalKey<FormState> usernamekey = GlobalKey<FormState>();
  GlobalKey<FormState> phonekey = GlobalKey<FormState>();
  GlobalKey<FormState> _formstate = GlobalKey<FormState>();

  bool editable = true;
  bool gender = true;
  @override
  void initState() {
    if (FirebaseAuth.instance.currentUser!.displayName != null &&
        FirebaseAuth.instance.currentUser!.displayName != '')
      usernamecontroller.text = FirebaseAuth.instance.currentUser!.displayName!;
    if (FirebaseAuth.instance.currentUser!.phoneNumber != null &&
        FirebaseAuth.instance.currentUser!.phoneNumber != '')
      phonecontroller.text = FirebaseAuth.instance.currentUser!.phoneNumber!;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        iconTheme: IconThemeData(size: iconsize),
        title: Text('Edit profile', style: TextStyle(fontSize: textlargefont)),
        actions: [
          IconButton(
            onPressed: () {
              if (usernamecontroller.text.isEmpty) {
              } else {
                usercontroller()
                    .editaccount(usernamecontroller, phonecontroller);
                setState(() {
                  editable = !editable;
                });
              }
            },
            icon: Icon(editable ? Icons.done : Icons.edit),
            iconSize: iconsize,
          ),
        ],
      ),
      body: Form(
        key: _formstate,
        child: Column(
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Profile_picture(
                    editable,
                    MediaQuery.of(context).size.height / 6,
                    MediaQuery.of(context).size.height / 6),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 30),
              child: ListTile(
                title: Text('User Name :',
                    style: TextStyle(fontSize: textmiddlefont)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Custom_filed(fieldmodel(
                  icon: Icons.person,
                  hinttext: 'User Name',
                  fieldtype: Fieldtype.text,
                  texttype: TextInputType.name,
                  actiontype: TextInputAction.next,
                  controller: usernamecontroller,
                  key: usernamekey,
                  onSubmit: (x) {},
                  enabled: editable)),
            ),
            ListTile(
              title: Text('Phone Number :',
                  style: TextStyle(fontSize: textmiddlefont)),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Custom_filed(fieldmodel(
                  icon: Icons.phone,
                  hinttext: 'Phone Number',
                  texttype: TextInputType.phone,
                  actiontype: TextInputAction.done,
                  enabled: editable,
                  fieldtype: Fieldtype.phone,
                  controller: phonecontroller,
                  onSubmit: (x) {})),
            ),
          ],
        ),
      ),
    );
  }
}
