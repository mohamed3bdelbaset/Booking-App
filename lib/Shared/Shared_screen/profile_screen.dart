import 'package:adaptive_action_sheet/adaptive_action_sheet.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/Shared/Shared_screen/notifi_screen.dart';
import 'package:second_project/Controller/notification_controller.dart';
import 'package:second_project/Shared/Shared_screen/requst_screen.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Shared/Shared_widget/profile_picture.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/Shared/Shared_widget/share_widget.dart';
import 'package:second_project/User/User_view/editaccount_screen.dart';
import 'package:second_project/User/User_view/userticket_screen.dart';
import 'package:second_project/User/User_view/usertrips_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Profile_screen extends StatefulWidget {
  const Profile_screen({super.key});

  @override
  State<Profile_screen> createState() => _Profile_screen();
}

class _Profile_screen extends State<Profile_screen> {
  final List<Map<String, dynamic>> section = [
    {'name': 'Chat Bot', 'icon': Icons.api_sharp, 'route': 'chatBot'},
    {'name': 'Payment_method', 'icon': Icons.payment, 'route': 'Payment'},
    {'name': 'My QR code', 'icon': Icons.qr_code, 'route': 'qrcode'},
    {'name': 'Settings', 'icon': Icons.settings, 'route': 'settings'},
  ];
  bool isshow = false;
  @override
  void initState() {
    BlocProvider.of<notificationcontroller>(context).getnotification();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    notificationcontroller controller =
        BlocProvider.of<notificationcontroller>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        leading: Stack(
          alignment: Alignment.centerRight,
          children: [
            IconButton(
              onPressed: () async {
                if (controller.notification.isEmpty &&
                    controller.newnotification.isEmpty) {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Icon(Icons.notifications_none,
                          size: context.iconsize * 4),
                      actionsPadding: EdgeInsets.only(
                          right: context.ScreenWidth / 8,
                          left: context.ScreenWidth / 8,
                          bottom: 25),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5)),
                      insetPadding: EdgeInsets.only(
                          top: context.ScreenHeight / 14.5,
                          left: context.ScreenWidth / 35,
                          right: context.ScreenWidth / 35),
                      alignment: Alignment.topCenter,
                      actionsOverflowAlignment: OverflowBarAlignment.center,
                      actions: [
                        Text('You don\'t have any notifications\n',
                            style: TextStyle(
                                fontSize: context.LargeFont + 2,
                                fontWeight: FontWeight.w500)),
                        Text(
                            textAlign: TextAlign.center,
                            'Notifications let you quickly take action on upcoming or currant bookings',
                            style: TextStyle(fontSize: context.MiddleFont + 2)),
                      ],
                    ),
                  );
                } else {
                  SharedPreferences shared =
                      await SharedPreferences.getInstance();
                  Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Notifi_screen()))
                      .whenComplete(() {
                    shared.setBool('newnotification', false);
                    setState(() {});
                  });
                }
              },
              icon: Icon(Icons.notifications_none, size: context.iconsize),
            ),
            if (newnotification)
              Positioned(
                right: 5,
                child: Text('.',
                    style: TextStyle(
                        color: Colors.red, fontSize: context.LargeFont + 35)),
              )
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => showAdaptiveActionSheet(
              androidBorderRadius: 15,
              context: context,
              title: Divider(
                color: Colors.grey,
                thickness: 6,
                endIndent: context.ScreenWidth / 2.4,
                indent: context.ScreenWidth / 2.4,
                height: 0,
              ),
              actions: <BottomSheetAction>[
                for (Map i in section)
                  adaptive(i['icon'], i['name'], i['route']),
                BottomSheetAction(
                  leading: Icon(Icons.logout,
                      size: context.MiddleFont, color: Colors.red),
                  title: Text(
                    'Log Out',
                    style: TextStyle(
                        color: Colors.red, fontSize: context.MiddleFont),
                  ),
                  onPressed: (context) {
                    Navigator.pop(context);
                    showDialog(
                      barrierDismissible: false,
                      context: context,
                      builder: (context) => AlertDialog(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15)),
                        title: Align(
                          alignment: Alignment.center,
                          child: Text('Are you sure want to Log out?',
                              style: TextStyle(fontSize: context.MiddleFont)),
                        ),
                        actionsPadding: EdgeInsets.all(0),
                        actionsAlignment: MainAxisAlignment.center,
                        actions: [
                          TextButton(
                            style: TextButton.styleFrom(
                                fixedSize: Size(context.ScreenWidth / 2.7,
                                    context.ScreenHeight / 22)),
                            onPressed: () => Navigator.pop(context),
                            child: Text('    Cancel    ',
                                style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: context.MiddleFont)),
                          ),
                          TextButton(
                            style: TextButton.styleFrom(
                                fixedSize: Size(context.ScreenWidth / 2.7,
                                    context.ScreenHeight / 22)),
                            onPressed: () async {
                              if (FirebaseAuth
                                          .instance.currentUser!.phoneNumber ==
                                      null ||
                                  '${FirebaseAuth.instance.currentUser!.phoneNumber}' ==
                                      '') {
                                Navigator.pop(context);
                                linkphone();
                              } else {
                                Navigator.pop(context);
                                await FirebaseAuth.instance.signOut();
                              }
                            },
                            child: Text('    Log Out    ',
                                style: TextStyle(fontSize: context.MiddleFont)),
                          )
                        ],
                      ),
                    );
                  },
                )
              ],
            ),
            icon: Icon(Icons.menu, size: context.iconsize),
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10, bottom: 5),
            child: Profile_picture(
                false, context.ScreenHeight / 8, context.ScreenHeight / 8),
          ),
          if (FirebaseAuth.instance.currentUser!.displayName == null ||
              FirebaseAuth.instance.currentUser!.displayName == '')
            Text('@User name\n', style: TextStyle(fontSize: context.LargeFont))
          else
            Text('@${FirebaseAuth.instance.currentUser!.displayName}\n',
                style: TextStyle(fontSize: context.MiddleFont)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                style: TextButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    fixedSize: Size(
                        context.ScreenWidth / 3, context.ScreenHeight / 20)),
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => Editaccount_screen())),
                child: Text('Edit profile',
                    style: TextStyle(
                        color: Colors.white, fontSize: context.MiddleFont)),
              ),
              Share_widget(true, 'https://AceBus/${UserId}'),
              IconButton(
                onPressed: () {
                  isshow = !isshow;
                  setState(() {});
                },
                icon: Icon(
                  isshow
                      ? Icons.arrow_drop_up_outlined
                      : Icons.arrow_drop_down_outlined,
                  size: context.iconsize,
                ),
              ),
            ],
          ),
          if (isshow)
            Container(
              height: context.ScreenHeight / 6,
              padding: const EdgeInsets.all(8.0),
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  usersection(
                      Icons.beach_access_outlined,
                      'My Trips',
                      () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => Usertrips_screen()))),
                  usersection(
                    Icons.airplane_ticket,
                    'My Tickets',
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Userticket_screen()),
                    ),
                  ),
                  if (UserId == admin)
                    usersection(
                      Icons.request_page,
                      'Company Requst',
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => Requst_screen()),
                      ),
                    ),
                ],
              ),
            )
        ],
      ),
    );
  }

  Padding usersection(IconData icon, String data, void Function()? onPressed) {
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15), side: BorderSide()),
            fixedSize: Size(context.ScreenWidth / 3, context.ScreenHeight)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                size: largetext(context.ScreenHeight) + 20,
                color: Colors.blueGrey),
            Text('${data}',
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: middletext(context.ScreenHeight)))
          ],
        ),
      ),
    );
  }

  BottomSheetAction adaptive(IconData icon, String name, String route) {
    return BottomSheetAction(
        leading:
            Icon(icon, size: largetext(MediaQuery.of(context).size.height)),
        title: Text(name,
            style: TextStyle(
                fontSize: middletext(MediaQuery.of(context).size.height))),
        onPressed: (context) => Navigator.pushReplacementNamed(context, route));
  }

  Future linkphone() {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => AlertDialog(
        insetPadding:
            EdgeInsets.symmetric(horizontal: context.ScreenWidth / 9.8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        titlePadding: const EdgeInsets.fromLTRB(35, 15, 35, 0),
        title: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(35, 0, 35, 8),
              child: Text(
                  textAlign: TextAlign.center,
                  'Your account needs to be updated',
                  style: TextStyle(fontSize: largetext(context.ScreenHeight))),
            ),
            Text(
                textAlign: TextAlign.center,
                'To keep your account secure,link your phone number or email address before you log out',
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: middletext(context.ScreenHeight))),
          ],
        ),
        actionsPadding: EdgeInsets.fromLTRB(10, 10, 10, 5),
        actions: [
          Divider(color: Colors.grey, height: 0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                style: TextButton.styleFrom(
                    fixedSize: Size(
                        context.ScreenWidth / 3, context.ScreenHeight / 22)),
                onPressed: () async {
                  Navigator.pop(context);
                  await FirebaseAuth.instance.signOut();
                },
                child: Text('Not now',
                    style: TextStyle(
                        color: Colors.grey,
                        fontSize: middletext(context.ScreenHeight))),
              ),
              TextButton(
                style: TextButton.styleFrom(
                    fixedSize: Size(
                        context.ScreenWidth / 3, context.ScreenHeight / 22)),
                onPressed: () async {},
                child: Text('Link phone',
                    style:
                        TextStyle(fontSize: middletext(context.ScreenHeight))),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
