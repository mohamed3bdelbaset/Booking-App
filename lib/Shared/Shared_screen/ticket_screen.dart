import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:second_project/Model/acebus_model.dart';
import 'package:second_project/States/acebus_states.dart';
import 'package:second_project/Controller/acebus_controller.dart';
import 'package:second_project/Controller/categery_controller.dart';
import 'package:second_project/States/category_states.dart';
import 'package:second_project/Shared/Shared_screen/filter_screen.dart';
import 'package:second_project/Shared/Shared_themes/shared_color.dart';
import 'package:second_project/Shared/Shared_widget/addTicket_widget.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/Shared/Shared_widget/tickets_widget.dart';

class Ticket_screen extends StatefulWidget {
  const Ticket_screen({super.key});

  @override
  State<Ticket_screen> createState() => _Ticket_screenState();
}

class _Ticket_screenState extends State<Ticket_screen> {
  bool isspecial = true;
  List<Map<String, dynamic>> categery = [
    {'name': 'All', "icon": Icons.grid_view_sharp},
    {'name': 'Train', "icon": Icons.directions_subway_filled_outlined},
    {"name": "Bus", 'icon': Icons.directions_bus_sharp},
    {'name': 'Car', 'icon': Icons.drive_eta_rounded},
    {'name': 'Plane', 'icon': Icons.airplanemode_active}
  ];
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    ticketscontroller controller = BlocProvider.of<ticketscontroller>(context);
    List<ticketsmodel> Ticket =
        !isspecial ? controller.normalticket : controller.special;
    return RefreshIndicator(
      onRefresh: () {
        BlocProvider.of<categerycontroller>(context).getcategerys();
        return BlocProvider.of<ticketscontroller>(context).getTickets();
      },
      child: StreamBuilder(
        stream: InternetConnectionChecker().onStatusChange,
        builder: (context, snapshot) {
          if (snapshot.data == InternetConnectionStatus.connected) {
            BlocProvider.of<categerycontroller>(context).getcategerys();
            BlocProvider.of<ticketscontroller>(context).getTickets();
          }
          return Scaffold(
            body: BlocBuilder<ticketscontroller, Ticketsstates>(
              builder: (context, state) {
                if (state is GetTicketslodingstate) {
                  return Center(child: CircularProgressIndicator.adaptive());
                } else if (state is GetTicketsErrorstate) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.wifi_off, size: iconsize * 3.5),
                      ListTile(
                        title: Text('\nNo internet Connection',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: textlargefont)),
                        subtitle: Text(
                          'Try these steps to get back online',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: textmiddlefont),
                        ),
                      ),
                      directions('Check your modem and router'),
                      directions('Reconnect to Wi-Fi'),
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: TextButton(
                          style: TextButton.styleFrom(
                              backgroundColor: Colors.blue[700],
                              fixedSize: Size(
                                  screensize.width / 4, screensize.height / 25),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                      screensize.height >= 1080 ? 15 : 8))),
                          onPressed: () {
                            BlocProvider.of<categerycontroller>(context)
                                .getcategerys();
                            BlocProvider.of<ticketscontroller>(context)
                                .getTickets();
                          },
                          child: Text('Try again',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: textlargefont - 2)),
                        ),
                      )
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      categerysection(),
                      Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 15.0, right: 10),
                            child: TextButton(
                              style: TextButton.styleFrom(
                                  backgroundColor:
                                      Theme.of(context).highlightColor,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10))),
                              onPressed: () {
                                isspecial = true;
                                setState(() {});
                              },
                              child: Row(
                                children: [
                                  Icon(Icons.attach_money_sharp,
                                      size: iconsize - 5,
                                      color: Sharedcolors.orangecolor),
                                  Text(
                                    '  Special Price  ',
                                    style: TextStyle(
                                        color: Theme.of(context)
                                            .textTheme
                                            .titleLarge!
                                            .color,
                                        fontSize: textmiddlefont),
                                  )
                                ],
                              ),
                            ),
                          ),
                          TextButton(
                            style: TextButton.styleFrom(
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10))),
                            onPressed: () {
                              isspecial = false;
                              setState(() {});
                            },
                            child: Row(
                              children: [
                                Icon(Icons.airplane_ticket,
                                    size: iconsize - 5,
                                    color: Sharedcolors.orangecolor),
                                Text('  Only With Ticket  ',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: textmiddlefont))
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => showModalBottomSheet(
                                isScrollControlled: true,
                                isDismissible: false,
                                elevation: 3.0,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20)),
                                context: context,
                                builder: (context) => AddTicket()),
                            icon: Icon(Icons.add, size: iconsize),
                          )
                        ],
                      ),
                      Expanded(
                        child: ListView.builder(
                            itemCount: Ticket.length,
                            padding: EdgeInsets.only(bottom: 15),
                            itemBuilder: (context, index) =>
                                Tickets_widget(Ticket, index)),
                      )
                    ],
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }

  categerysection() {
    Size screensize = MediaQuery.of(context).size;
    categerycontroller controller =
        BlocProvider.of<categerycontroller>(context);
    return BlocBuilder<categerycontroller, categerystates>(
      builder: (context, state) {
        if (state is getcategeriesErrorstates) {
          return Container(
            height: screensize.height / 6.5,
            alignment: Alignment.center,
            child: Text('Something went wrong',
                style: TextStyle(fontSize: largetext(screensize.height))),
          );
        } else {
          return Container(
            height: screensize.height / 5,
            margin: EdgeInsets.only(top: 25, bottom: 15),
            padding: EdgeInsets.only(right: 10),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.categeries.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.fromLTRB(10, 20, 0, 0),
                child: InkWell(
                  onTap: () {
                    controller
                        .filter(controller.categeries[index],
                            BlocProvider.of<ticketscontroller>(context).tickets)
                        .then((value) => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => Filter_screen(
                                      '${controller.categeries[index].categeryname}',
                                    ))));
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: screensize.height / 8,
                        width: screensize.height / 8,
                        decoration: BoxDecoration(
                            color: Theme.of(context).highlightColor,
                            borderRadius: BorderRadius.circular(20)),
                        child: Icon(categery[index]['icon'],
                            size: iconSize(screensize.height) * 1.5),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text(
                            '${controller.categeries[index].categeryname}',
                            style: TextStyle(
                                fontSize: middletext(screensize.height))),
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        }
      },
    );
  }

  directions(String data) {
    Size screensize = MediaQuery.of(context).size;
    double padding = screensize.width <= 480
        ? screensize.width / 4.36
        : screensize.width / 3.1;
    return Padding(
      padding: EdgeInsets.only(left: padding, right: padding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
              padding: EdgeInsets.all(5),
              margin: EdgeInsets.only(right: 5),
              decoration: BoxDecoration(shape: BoxShape.circle),
              child: Icon(Icons.done, size: iconSize(screensize.height) - 12)),
          Text(
              textAlign: TextAlign.center,
              data,
              style: TextStyle(fontSize: middletext(screensize.height))),
        ],
      ),
    );
  }
}
