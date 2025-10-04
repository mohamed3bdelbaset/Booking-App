import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/Shared/Shared_screen/travel_details.dart';
import 'package:second_project/Controller/discover_controller.dart';
import 'package:second_project/Controller/notification_controller.dart';
import 'package:second_project/Model/notification_model.dart';
import 'package:second_project/States/notification_state.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';

class Notifi_screen extends StatefulWidget {
  const Notifi_screen({super.key});

  @override
  State<Notifi_screen> createState() => _Notifi_screenState();
}

class _Notifi_screenState extends State<Notifi_screen> {
  @override
  void initState() {
    AwesomeNotifications().cancelAll();
    newnotification = false;
    setState(() {});
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return RefreshIndicator(
      onRefresh: () {
        return BlocProvider.of<notificationcontroller>(context)
            .getnotification();
      },
      child: Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(size: iconsize),
          title:
              Text('Notification', style: TextStyle(fontSize: textlargefont)),
        ),
        body: BlocBuilder<notificationcontroller, notificationstate>(
          builder: (context, state) {
            notificationcontroller controller =
                BlocProvider.of<notificationcontroller>(context);
            if (state is getnotificationloadingstate) {
              return Center(child: CircularProgressIndicator.adaptive());
            } else {
              return ListView(
                children: [
                  if (controller.newnotification.isNotEmpty)
                    ListTile(
                      title: Text('New',
                          style: TextStyle(fontSize: textmiddlefont)),
                    ),
                  for (int index = 0;
                      index < controller.newnotification.length;
                      index++)
                    notificationsection(
                        controller.newnotification.reversed.toList(), index),
                  if (controller.notification.isNotEmpty)
                    ListTile(
                      title: Text('Earlier',
                          style: TextStyle(fontSize: textmiddlefont)),
                    ),
                  for (int index = 0;
                      index < controller.notification.length;
                      index++)
                    notificationsection(
                        controller.notification.reversed.toList(), index)
                ],
              );
            }
          },
        ),
      ),
    );
  }

  notificationsection(List notifilist, int index) {
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    if (notifilist.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () {
            BlocProvider.of<Tripcontroller>(context)
                .notification_road(notifilist[index].tripid)
                .whenComplete(() => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => Travel_details(
                            BlocProvider.of<Tripcontroller>(context)
                                .search[0]))));
          },
          child: Row(
            children: [
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    maxRadius: iconsize + 15,
                    minRadius: iconsize + 15,
                    backgroundImage: NetworkImage(notifilist[index].image),
                  ),
                  Container(
                    height: MediaQuery.of(context).size.height / 35,
                    width: MediaQuery.of(context).size.height / 35,
                    decoration: BoxDecoration(
                        color: notifilist[index].title.contains('Recommended')
                            ? Colors.amber
                            : notifilist[index].title.contains('Expired')
                                ? Colors.red
                                : Colors.blue,
                        shape: BoxShape.circle),
                    alignment: Alignment.center,
                    child: notifilist[index].title.contains('Recommended')
                        ? Icon(Icons.stadium_sharp,
                            color: Colors.white, size: iconsize - 5)
                        : notifilist[index].title.contains('Expired')
                            ? Icon(Icons.timer_sharp,
                                color: Colors.white, size: iconsize - 5)
                            : Icon(Icons.airlines_rounded,
                                color: Colors.white, size: iconsize - 5),
                  )
                ],
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 10, right: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(notifilist[index].title,
                          maxLines: 3,
                          style: TextStyle(fontSize: textmiddlefont)),
                      Text(
                          '${BlocProvider.of<notificationcontroller>(context).datefilter(notifilist[index].date)}',
                          style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: textmiddlefont))
                    ],
                  ),
                ),
              ),
              if (notifilist[index].userid != '')
                IconButton(
                  onPressed: () => showModalBottomSheet(
                      showDragHandle: true,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(15),
                              topRight: Radius.circular(15))),
                      context: context,
                      builder: (context) =>
                          removenotification(notifilist[index])),
                  icon: Icon(Icons.more_horiz, size: iconsize),
                )
            ],
          ),
        ),
      );
    } else {
      return SizedBox();
    }
  }

  removenotification(notificationmodel notification) {
    Size screensize = MediaQuery.of(context).size;
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return Container(
      height: notifi_screenheight(screensize.height),
      child: Column(
        children: [
          CircleAvatar(
            maxRadius: iconsize + 10,
            minRadius: iconsize + 10,
            backgroundImage: NetworkImage(notification.image),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 45, right: 45, top: 5),
            child: Text(
                textAlign: TextAlign.center,
                notification.title,
                style: TextStyle(fontSize: textmiddlefont)),
          ),
          Divider(
            color: Colors.grey,
            endIndent: 20,
            indent: 20,
          ),
          ListTile(
            onTap: () {
              BlocProvider.of<notificationcontroller>(context)
                  .deletenotification(notification)
                  .whenComplete(() => Navigator.pop(context));
            },
            leading: Icon(Icons.remove_circle_outline),
            title: Text('Remove this notification',
                style: TextStyle(fontSize: textmiddlefont)),
          ),
          ListTile(
            onTap: () {},
            leading: Icon(Icons.feedback_outlined),
            title: Text('Report issue to Notification Team',
                style: TextStyle(fontSize: textmiddlefont)),
          )
        ],
      ),
    );
  }
}
