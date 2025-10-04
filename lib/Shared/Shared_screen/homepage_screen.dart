import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
// import 'package:open_settings/open_settings.dart';
import 'package:second_project/Shared/Shared_screen/search_screen.dart';
import 'package:second_project/Shared/Shared_screen/travel_details.dart';
import 'package:second_project/Controller/acebus_controller.dart';
import 'package:second_project/Controller/discover_controller.dart';
import 'package:second_project/States/discover_state.dart';
import 'package:second_project/Shared/Shared_screen/discover_screen.dart';
import 'package:second_project/Shared/Shared_screen/ticket_details.dart';
import 'package:second_project/Shared/Shared_themes/shared_color.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';
import 'package:second_project/Shared/Shared_widget/discover_widget.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';

import '../Shared_themes/config.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  TextEditingController firststep = TextEditingController();
  TextEditingController secondstep = TextEditingController();
  TextEditingController datacontroller = TextEditingController();

  GlobalKey<FormState> firststepkey = GlobalKey<FormState>();
  GlobalKey<FormState> secondstepkey = GlobalKey<FormState>();
  GlobalKey<FormState> datakey = GlobalKey<FormState>();

  GlobalKey<FormState> _formstate = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    Tripcontroller controller = BlocProvider.of<Tripcontroller>(context);
    return RefreshIndicator(
      onRefresh: () {
        return controller.gettrip();
      },
      child: StreamBuilder(
        stream: InternetConnectionChecker().onStatusChange,
        builder: (context, snapshot) {
          if (snapshot.data == InternetConnectionStatus.connected) {
            controller.gettrip();
          }
          return Scaffold(
            body: BlocBuilder<Tripcontroller, Tripstates>(
              builder: (context, state) {
                if (state is GetTripLoadingstate) {
                  return Center(child: CircularProgressIndicator.adaptive());
                } else if (state is GetTripErrorstate) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        iconSize: iconsize * 2.8,
                        onPressed: () => controller.gettrip(),
                        icon: Icon(Icons.wifi_off),
                      ),
                      Text('AceBus Unavaliable',
                          style: TextStyle(fontSize: textlargefont)),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(25, 0, 25, 5),
                        child: Text(
                            textAlign: TextAlign.center,
                            'The AceBus app isn\'t connected to the internet. To view AceBus, check your connection, then try again.',
                            style: TextStyle(fontSize: textmiddlefont)),
                      ),
                      TextButton(
                        style: TextButton.styleFrom(
                            backgroundColor: Colors.blue[700],
                            fixedSize: Size(
                                screensize.width / 2.5, screensize.height / 23),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    screensize.height >= 1080 ? 15 : 8))),
                        onPressed: () {
                          // OpenSettings.openWIFISetting();
                        },
                        child: Text('Go to settings',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: textlargefont - 2)),
                      )
                    ],
                  );
                } else {
                  return ListView(
                    children: [
                      discountsection(),
                      ListTile(
                        onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => Discover_screen())),
                        title: Text(
                          ' Discover new places',
                          style: TextStyle(
                              fontSize: textlargefont,
                              fontWeight: FontWeight.w500),
                        ),
                        trailing: Text('more  ',
                            style: TextStyle(fontSize: textmiddlefont)),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                        child: Discover_widget(true, controller.trip),
                      ),
                      ListTile(
                        title: Text('Plan your perfict trip!',
                            style: TextStyle(
                                fontSize: textlargefont,
                                fontWeight: FontWeight.w500)),
                      ),
                      Column(
                        children: [
                          Container(
                            width: screensize.width / 1.1,
                            padding: EdgeInsets.fromLTRB(15, 0, 15, 0),
                            child: Form(
                              key: _formstate,
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 10),
                                    child: Custom_filed(fieldmodel(
                                      labelText: 'Enter your location',
                                      borderRadius: 5.0,
                                      controller: firststep,
                                      key: firststepkey,
                                    )),
                                  ),
                                  Custom_filed(fieldmodel(
                                    labelText: 'Enter your destination',
                                    controller: secondstep,
                                    borderRadius: 5.0,
                                    key: secondstepkey,
                                  )),
                                  TextButton(
                                    onPressed: () async {
                                      DateTime? date = await showDatePicker(
                                          context: context,
                                          initialDate: DateTime.now(),
                                          firstDate: DateTime.now(),
                                          lastDate: DateTime.now()
                                              .add(Duration(days: 730)));
                                      if (date != null) {
                                        datacontroller.text =
                                            date.toString().substring(0, 10);
                                      }
                                      setState(() {});
                                    },
                                    child: Row(
                                      children: [
                                        Container(
                                          width: screensize.width / 1.5,
                                          margin: EdgeInsets.only(right: 8),
                                          child: Custom_filed(fieldmodel(
                                            hinttext: 'Select data',
                                            borderRadius: 5.0,
                                            controller: datacontroller,
                                            key: datakey,
                                            icon: Icons.calendar_month_outlined,
                                            enabled: false,
                                          )),
                                        ),
                                        Icon(Icons.calendar_month_outlined,
                                            size: iconsize)
                                      ],
                                    ),
                                  ),
                                  TextButton(
                                    style: TextButton.styleFrom(
                                        fixedSize: Size(screensize.width / 1.8,
                                            screensize.height / 18),
                                        backgroundColor: Sharedcolors.blue,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(10))),
                                    onPressed: () {
                                      if (_formstate.currentState!.validate())
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    Search_screen(
                                                        'search',
                                                        firststep.text.trim(),
                                                        secondstep.text.trim(),
                                                        datacontroller.text)));
                                    },
                                    child: Text('Search journey',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: textmiddlefont)),
                                  )
                                ],
                              ),
                            ),
                          ),
                          cheapest()
                        ],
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

  discountsection() {
    Size screensize = MediaQuery.of(context).size;
    Tripcontroller controller = BlocProvider.of<Tripcontroller>(context);
    return Container(
      height: homepage_screendiscountheight(screensize.height),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: controller.discount.length,
        itemBuilder: (context, index) => InkWell(
          onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => Travel_details(controller.discount[index]))),
          child: Container(
            margin: EdgeInsets.fromLTRB(20, 10, 5, 25),
            padding: EdgeInsets.all(15),
            width: screensize.width / 1.13,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: discountsection_color(index),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    '    ${controller.discount[index].tripfrom}  to ${controller.discount[index].tripto}',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: middletext(screensize.height))),
                ListTile(
                  title: Text(
                      '${controller.discount[index].tripdiscount} % discount',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: smalltext(screensize.height))),
                  trailing: Container(
                    height: screensize.height / 28,
                    width: screensize.width / 6.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade600,
                          offset: Offset(0, 2),
                          blurRadius: 10.0,
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Text('Get Now',
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: smalltext(screensize.height))),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  least() {
    List least = [];
    int index = 0;
    ticketscontroller controller = BlocProvider.of<ticketscontroller>(context);
    try {
      for (int i = 0; i < controller.special.length; i++) {
        least.add(controller.special[i].Price);
      }
      double leastprice =
          least.reduce((curr, next) => curr < next ? curr : next);
      index = least.indexWhere((element) => element == leastprice);
      return index;
    } catch (e) {
      print(e);
    }
  }

  cheapest() {
    ticketscontroller controller = BlocProvider.of<ticketscontroller>(context);
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double textsmallfont = smalltext(MediaQuery.of(context).size.height);
    if (BlocProvider.of<ticketscontroller>(context).special.isNotEmpty) {
      return Column(
        children: [
          ListTile(
            title: Text('Cheap Tickets',
                style: TextStyle(
                    fontSize: textlargefont, fontWeight: FontWeight.w500)),
            subtitle: Text(
              ' from ${controller.special[least()].From} to ${controller.special[least()].To}',
              style: TextStyle(fontSize: textsmallfont),
            ),
          ),
          Container(
            width: homepage_screencheapestwidth(screensize.width),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.transparent,
                border: Border.all(color: Colors.grey)),
            margin: EdgeInsets.only(bottom: 10),
            padding: EdgeInsets.only(
                top: 25,
                bottom: 25,
                left: homepage_screencheapestwidth(screensize.width) / 10,
                right: 0),
            child: Row(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Cheapest',
                        style: TextStyle(
                            color: Colors.grey, fontSize: textlargefont)),
                    Text('\$ ${controller.special[least()].Price}',
                        style: TextStyle(fontSize: textlargefont)),
                    TextButton(
                      onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) =>
                                  Ticket_details(controller.special[least()]))),
                      child: Text('Find ticket',
                          style: TextStyle(fontSize: textsmallfont)),
                    )
                  ],
                ),
                Spacer(),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Average',
                        style: TextStyle(
                            color: Colors.grey, fontSize: textlargefont)),
                    Text(
                        '\$ ${controller.tickets[((controller.tickets.length / 2).floor())].Price}',
                        style: TextStyle(fontSize: textlargefont)),
                    Row(
                      children: [
                        Icon(Icons.lightbulb, size: textmiddlefont),
                        Container(
                          width:
                              homepage_screencheapestwidth(screensize.width) /
                                  2,
                          child: ListTile(
                            title: Text(
                                'find a cheap fare by took as far in advince',
                                style: TextStyle(fontSize: textsmallfont)),
                          ),
                        )
                      ],
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      );
    } else {
      return SizedBox(
        height: screensize.height / 12,
      );
    }
  }
}
