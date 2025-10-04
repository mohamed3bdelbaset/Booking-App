library config.globals;

import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/Model/discover_model.dart';
import 'package:second_project/Controller/notification_controller.dart';
import 'package:second_project/Model/notification_model.dart';
import 'package:second_project/Shared/Shared_themes/shared_color.dart';
import 'package:second_project/Shared/Shared_themes/theme_mode.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

myTheme currentTheme = myTheme();
String UserId = FirebaseAuth.instance.currentUser!.uid;
bool tripslike = false;
bool expired = true;
bool booking = true;
bool newnotification = false;
bool exsistuser = false;
String previouspicture = '';
String previousname = '';
String admin = 'rergb6J0erTvgEVSXu8WSoDqxss2';

NotificationWidget(tripmodel trip, String user, String description, Color color,
    BuildContext context) async {
  notificationcontroller controller =
      BlocProvider.of<notificationcontroller>(context);
  bool exsist = false;
  List id = [];
  await controller.getnotification();
  if (controller.notification.isNotEmpty ||
      controller.newnotification.isNotEmpty) {
    for (int i = 0; i < controller.notification.length; i++) {
      id.add(controller.notification[i].notificationid);
    }
    for (int i = 0; i < controller.newnotification.length; i++) {
      id.add(controller.newnotification[i].notificationid);
    }
    int index = id.indexWhere((element) =>
        element == '${description.hashCode + trip.tripName.hashCode}');
    if (index == -1) {
      exsist = false;
    } else {
      exsist = true;
    }
  } else {
    exsist = false;
  }
  await AwesomeNotifications().isNotificationAllowed().then((iAallowed) {
    if (iAallowed && !exsist) {
      AwesomeNotifications().createNotification(
          schedule: description.contains('booked')
              ? NotificationCalendar(millisecond: 20, repeats: false)
              : NotificationCalendar(millisecond: 20, repeats: false),
          content: NotificationContent(
              id: description.hashCode + trip.tripName.hashCode,
              channelKey: 'basic_channel',
              color: color,
              notificationLayout: NotificationLayout.BigPicture,
              bigPicture: trip.tripimage[0],
              title: trip.tripName,
              body: description));
      controller.addnotification(notificationmodel(
          id: '',
          tripid: trip.tripid,
          image: trip.tripimage[0],
          notificationid: '${description.hashCode + trip.tripName.hashCode}',
          title: description,
          date: DateTime.now().toString(),
          userid: user.startsWith('@') ? UserId : user));
      if (user.startsWith('@'))
        controller.addnotification(notificationmodel(
            id: '',
            tripid: trip.tripid,
            image: trip.tripimage[0],
            notificationid: '${description.hashCode + trip.tripName.hashCode}',
            title:
                'Your flight has been booked by ${FirebaseAuth.instance.currentUser!.email}',
            date: DateTime.now().toString(),
            userid: user.substring(1)));
    }
  });
  if (!exsist) {
    SharedPreferences shared = await SharedPreferences.getInstance();
    shared.setBool('newnotification', true);
    newnotification = true;
  }
}

discountsection_color(int index) {
  if (index == 0) {
    return Sharedcolors.blue;
  } else if (index / 5 == double.parse('${((index - 1) / 5).round()}.2')) {
    return Sharedcolors.orangecolor;
  } else if (index == 2 ||
      index / 5 == double.parse('${(((index - 1) / 5).round())}.4')) {
    return Sharedcolors.green;
  } else if (index == 3 ||
      index / 5 == double.parse('${((index - 1) / 5).round()}.6')) {
    return Sharedcolors.suborange;
  } else if (index == 4 ||
      index / 5 == double.parse('${((index - 2) / 5).round()}.8')) {
    return Colors.grey.shade800;
  } else if (index == 5 ||
      index / 5 == double.parse('${((index - 1) / 5).round()}')) {
    return Sharedcolors.blue;
  }
  return Colors.black;
}

extension BuildContextHelper on BuildContext {
  double get ScreenHeight => MediaQuery.of(this).size.height;
  double get ScreenWidth => MediaQuery.of(this).size.width;

  double get LargeFont => largetext(ScreenHeight);
  double get MiddleFont => middletext(ScreenHeight);
  double get SmallFont => smalltext(ScreenHeight);
  double get iconsize => iconSize(ScreenHeight);
}

String selectLocation = '';
