import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/Model/discover_model.dart';
import 'package:second_project/Shared/Shared_widget/alert_widget.dart';
import 'package:second_project/Controller/buy_controller.dart';
import 'package:second_project/Shared/Shared_screen/booking_screen.dart';
import 'package:second_project/States/buy_states.dart';

import '../Shared_widget/responsive_widget.dart';

// ignore: must_be_immutable
class Seat_screen extends StatefulWidget {
  tripmodel trip;
  Seat_screen(this.trip, {super.key});

  @override
  State<Seat_screen> createState() => _Seat_screenState();
}

class _Seat_screenState extends State<Seat_screen> {
  String seat = 'none';
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        iconTheme: IconThemeData(size: iconsize, color: Colors.black),
        title: Text('Choose Seat',
            style: TextStyle(color: Colors.black, fontSize: textlargefont)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        height: screensize.height / 16,
        width: screensize.width,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 180,
              margin: EdgeInsets.only(left: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Selected Seats',
                      style: TextStyle(
                          color: Colors.black, fontSize: textmiddlefont)),
                  Row(children: [
                    Icon(Icons.airline_seat_recline_normal,
                        color: Colors.blue, size: iconsize),
                    Text(seat,
                        style: TextStyle(
                            color: Colors.grey, fontSize: textmiddlefont))
                  ]),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton(
                onPressed: () {
                  if (seat != 'none') {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => Booking_screen(widget.trip, seat)));
                  } else {
                    alert_widget('You shoud select seat number to Continue.',
                        Icons.error_outline, context);
                  }
                },
                style: TextButton.styleFrom(
                    backgroundColor: Colors.blue,
                    elevation: 3.0,
                    fixedSize:
                        Size(screensize.width / 2.5, screensize.height / 15),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15))),
                child: Text('Choose',
                    style: TextStyle(
                        color: Colors.white, fontSize: textlargefont)),
              ),
            )
          ],
        ),
      ),
      body: Container(
        height: screensize.height,
        width: screensize.width,
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/seat.png'), fit: BoxFit.cover)),
        alignment: Alignment.centerLeft,
        child: BlocBuilder<buycontroller, buystates>(
          builder: (context, state) {
            buycontroller controller = BlocProvider.of<buycontroller>(context);
            if (state is getbuyloadingstates) {
              return Padding(
                padding: EdgeInsets.only(left: screensize.width / 3.5),
                child: CircularProgressIndicator.adaptive(),
              );
            } else if (state is getbuyErrorstates) {
              return Text('         Something went wrong',
                  style: TextStyle(fontSize: textmiddlefont));
            } else {
              return Container(
                width: screensize.width / 1.65,
                child: ListTile(
                  title: Text('Select available Seat',
                      style: TextStyle(
                          color: Colors.black, fontSize: textmiddlefont)),
                  trailing: PopupMenuButton(
                    padding: EdgeInsets.only(bottom: 18),
                    elevation: 3.0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                    icon: Icon(Icons.arrow_drop_down,
                        color: Colors.black, size: iconsize + 5),
                    onSelected: (value) {
                      setState(() {
                        seat = value;
                      });
                    },
                    itemBuilder: (context) => <PopupMenuEntry>[
                      for (int i = 0;
                          i < controller.availablebooking.length;
                          i++)
                        PopupMenuItem(
                            value: '${controller.availablebooking[i]}',
                            child: Text('${controller.availablebooking[i]}'))
                    ],
                  ),
                  subtitle: Divider(color: Colors.black),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
