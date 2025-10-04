import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/User/User_view/changepassword_screen.dart';
import 'package:second_project/User/User_view/deleteaccount_screen.dart';
import 'package:second_project/User/User_view/editaccount_screen.dart';

class Account_screen extends StatefulWidget {
  const Account_screen({super.key});

  @override
  State<Account_screen> createState() => _Account_screenState();
}

class _Account_screenState extends State<Account_screen> {
  @override
  Widget build(BuildContext context) {
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0.0,
          title: Text(
            'Account',
            style: TextStyle(fontSize: textlargefont),
          ),
          iconTheme: IconThemeData(size: iconsize)),
      body: ListView(
        children: [
          titlesection('User Information', () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => Editaccount_screen()));
          }),
          titlesection('Password', () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => Changepassword_screen()));
          }),
          titlesection('Deactivate or delete accout', () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => Deleteaccount_screen()));
          }),
        ],
      ),
    );
  }

  titlesection(String data, void Function()? onTap) {
    return ListTile(
      onTap: onTap,
      title: Text(
        data,
        style:
            TextStyle(fontSize: middletext(MediaQuery.of(context).size.height)),
      ),
      trailing: Icon(Icons.arrow_forward_ios,
          size: iconSize(MediaQuery.of(context).size.height) - 8,
          color: Colors.grey),
    );
  }
}
