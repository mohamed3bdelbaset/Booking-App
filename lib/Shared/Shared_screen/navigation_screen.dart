// ignore_for_file: deprecated_member_use

import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:second_project/Controller/discover_controller.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Shared/Shared_widget/alert_widget.dart';
import 'package:second_project/Shared/Shared_widget/drawer_widget.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/Controller/navigation_controller.dart';
import 'package:second_project/States/navigation_states.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Navigationbar_screen extends StatefulWidget {
  const Navigationbar_screen({super.key});

  @override
  State<Navigationbar_screen> createState() => _Navigationbar_screenState();
}

class _Navigationbar_screenState extends State<Navigationbar_screen> {
  void initState() {
    Future.delayed(Duration(seconds: 12), () {
      notificationallowed();
      BlocProvider.of<Tripcontroller>(context).usertrip.forEach((element) {
        if ((UserId == element.User && expired) &&
            DateTime.now().isAfter(DateTime.parse(element.Traveltime))) {
          NotificationWidget(element, UserId, 'Your trip has been Expired',
              Colors.red, context);
        }
      });
    });
    notification();
    appnotification();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return BlocBuilder<Navigationcontroller, Navigationstates>(
      builder: (context, state) {
        if (state is NavigationChangeState) {
          return StreamBuilder(
            stream: InternetConnectionChecker().onStatusChange,
            builder: (context, snapshot) {
              check();
              return Scaffold(
                drawerEdgeDragWidth: screensize.width / 4,
                drawer: Drawer_widget(),
                bottomNavigationBar: BottomNavigationBar(
                  items: [
                    _navigat(Icons.home_outlined, 'Home', Icons.home),
                    _navigat(Icons.airplane_ticket_outlined, 'Ticket',
                        Icons.airplane_ticket),
                    _navigat(Icons.add, 'Add Trip', Icons.add),
                    _navigat(
                        Icons.location_on_outlined, 'Map', Icons.location_on),
                    _navigat(Icons.person_outlined, 'Profile', Icons.person)
                  ],
                  elevation: 0.0,
                  backgroundColor: Colors.transparent,
                  selectedIconTheme: IconThemeData(size: iconsize),
                  unselectedIconTheme: IconThemeData(size: textmiddlefont + 2),
                  selectedLabelStyle: TextStyle(fontSize: textlargefont),
                  unselectedLabelStyle: TextStyle(fontSize: textmiddlefont),
                  type: BottomNavigationBarType.fixed,
                  currentIndex: state.currentIndex,
                  onTap: (i) {
                    BlocProvider.of<Navigationcontroller>(context).move(i);
                  },
                ),
                body: state.selectedScreen,
              );
            },
          );
        } else
          return SizedBox();
      },
    );
  }

  BottomNavigationBarItem _navigat(
      IconData icon, String label, IconData activeicon) {
    return BottomNavigationBarItem(
        icon: Icon(icon), label: label, activeIcon: Icon(activeicon));
  }

  Future check() async {
    bool connect = await InternetConnectionChecker().hasConnection;
    if (connect == false)
      alert_widget('No internet connection', Icons.error_outline, context);
  }

  notificationallowed() {
    Size screensize = MediaQuery.of(context).size;
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    AwesomeNotifications().isNotificationAllowed().then(
      (iAallowed) {
        if (!iAallowed) {
          showDialog(
            barrierDismissible: false,
            context: context,
            builder: (context) => AlertDialog(
              insetPadding:
                  EdgeInsets.symmetric(horizontal: screensize.width / 5.8),
              actionsPadding: EdgeInsets.all(0),
              elevation: 3.0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              title: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    textAlign: TextAlign.center,
                    '"AceBus" Would like to Send Your Push Notification',
                    style: TextStyle(fontSize: textmiddlefont + 3),
                  ),
                  Text(
                    textAlign: TextAlign.center,
                    'Notification may include alerts, sounds and icon badges. These can be configured in Settings',
                    style: TextStyle(fontSize: textmiddlefont),
                  )
                ],
              ),
              actionsAlignment: MainAxisAlignment.center,
              actions: [
                Divider(color: Colors.grey, height: 0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                        style: TextButton.styleFrom(
                            fixedSize: Size(screensize.width / 3.1,
                                screensize.height / 25)),
                        onPressed: () => Navigator.pop(context),
                        child: Text('Don\'t Allow',
                            style: TextStyle(fontSize: textmiddlefont))),
                    TextButton(
                        style: TextButton.styleFrom(
                            fixedSize: Size(screensize.width / 3.1,
                                screensize.height / 25)),
                        onPressed: () {
                          Navigator.pop(context);
                          AwesomeNotifications()
                              .requestPermissionToSendNotifications();
                        },
                        child: Text('Ok',
                            style: TextStyle(fontSize: textmiddlefont)))
                  ],
                )
              ],
            ),
          );
        }
      },
    );
  }

  appnotification() async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    try {
      if (shared.getBool('Expired') != null)
        expired = shared.getBool('Expired')!;
      if (shared.getBool('Liked') != null) tripslike = shared.getBool('Liked')!;
      if (shared.getBool('Booked') != null) booking = shared.getBool('Booked')!;
    } catch (e) {
      print(e);
    }
  }

  notification() async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    try {
      // ignore: unnecessary_null_comparison
      if (shared != null) {
        newnotification = shared.getBool('newnotification')!;
      } else {
        newnotification = false;
      }
    } catch (e) {
      newnotification = false;
    }
  }
}
