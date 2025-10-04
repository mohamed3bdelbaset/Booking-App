import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/User/User_view/verifyemail_screen.dart';

class Deleteaccount_screen extends StatefulWidget {
  const Deleteaccount_screen({super.key});

  @override
  State<Deleteaccount_screen> createState() => _Deleteaccount_screenState();
}

class _Deleteaccount_screenState extends State<Deleteaccount_screen> {
  @override
  Widget build(BuildContext context) {
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0.0,
          iconTheme: IconThemeData(size: iconsize)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 20, bottom: 20),
            child: ListTile(
              title: Text('Delete or deactivate?',
                  style: TextStyle(fontSize: textlargefont)),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                    'If you want to leave AceBus temporarily,simply deactivate your account.If you choose to delete your account instead,you won\'t be able to recover it after 30 days.',
                    style: TextStyle(fontSize: textmiddlefont)),
              ),
            ),
          ),
          titlesection(
              'Deactivate account',
              'No one can see your account, including all content that is stored in it. Reactivate your account and recover all content anvtime.',
              () {}),
          titlesection('Delete account permanently',
              'Your account and content will be deleted permanently. You may cancel the deletion request by reactivating your account within 30 days.',
              () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => Verifyemail_screen()));
          }),
        ],
      ),
    );
  }

  titlesection(String data, String subtitledata, void Function()? onTap) {
    return ListTile(
      onTap: onTap,
      title: Text(
        data,
        style:
            TextStyle(fontSize: middletext(MediaQuery.of(context).size.height)),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(subtitledata,
            style: TextStyle(
                color: Colors.grey,
                fontSize: smalltext(MediaQuery.of(context).size.height))),
      ),
      trailing: Icon(Icons.arrow_forward_ios,
          size: iconSize(MediaQuery.of(context).size.height) - 8,
          color: Colors.grey),
    );
  }
}
