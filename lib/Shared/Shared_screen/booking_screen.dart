// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/Shared/Shared_screen/travel_details.dart';
import 'package:second_project/Model/discover_model.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Shared/Shared_widget/alert_widget.dart';
import 'package:second_project/Shared/Shared_widget/share_widget.dart';
import 'package:second_project/Controller/buy_controller.dart';
import 'package:second_project/Model/buy_model.dart';
import 'package:second_project/Shared/Shared_screen/bookingresult_screen.dart';
import 'package:second_project/Controller/payment_controller.dart';

import '../Shared_widget/responsive_widget.dart';

// ignore: must_be_immutable
class Booking_screen extends StatefulWidget {
  tripmodel trip;
  String seat;
  Booking_screen(this.trip, this.seat, {super.key});

  @override
  State<Booking_screen> createState() => _Booking_screenState();
}

class _Booking_screenState extends State<Booking_screen> {
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        iconTheme: IconThemeData(size: iconsize),
        actions: [Share_widget(false, 'https://AceBus//${widget.trip.tripid}')],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: InkWell(
        onTap: () => showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            title: Text('Are you sure buy Ticket ?',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: textmiddlefont)),
            insetPadding:
                EdgeInsets.symmetric(horizontal: screensize.width / 8),
            actionsPadding: EdgeInsets.zero,
            actionsOverflowAlignment: OverflowBarAlignment.center,
            actions: [
              TextButton(
                onPressed: () {
                  BlocProvider.of<paymentcontroller>(context)
                      .getpayment()
                      .whenComplete(() {
                    if ('${BlocProvider.of<buycontroller>(context).user}' ==
                        UserId) {
                      Navigator.pop(context);
                      alert_widget('You already booked this flight',
                          Icons.airlines, context);
                    } else if (BlocProvider.of<paymentcontroller>(context)
                        .payment
                        .isEmpty) {
                      Navigator.pop(context);
                      alert_widget('You did\'t add payment method yet',
                          Icons.error_outline, context);
                    } else {
                      BlocProvider.of<buycontroller>(context)
                          .addbooking(
                              buymodel(
                                  buyid: '',
                                  seat: widget.seat,
                                  tripid: widget.trip.tripid,
                                  userid: UserId),
                              widget.trip.Availablepassengers)
                          .then((value) => Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => Bookingresult_screen(
                                      widget.trip, widget.seat))));
                    }
                  });
                },
                style: TextButton.styleFrom(
                    fixedSize: Size(screensize.width, screensize.height / 20)),
                child: Text('Buy Ticket',
                    style: TextStyle(
                        color: Colors.blue, fontSize: textmiddlefont)),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                style: TextButton.styleFrom(
                    fixedSize: Size(screensize.width, screensize.height / 20)),
                child: Text('Cancel',
                    style:
                        TextStyle(color: Colors.red, fontSize: textmiddlefont)),
              ),
            ],
          ),
        ),
        child: Container(
          height: screensize.height / 16,
          width: screensize.width / 1.1,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), color: Colors.blueGrey),
          alignment: Alignment.center,
          child: Text(
              'Buy ticket for ${(100 - widget.trip.tripdiscount) / 100 * (widget.trip.tripprice)}\$',
              style: TextStyle(color: Colors.white, fontSize: textlargefont)),
        ),
      ),
      body: ListView(
        children: [
          Container(
            margin: EdgeInsets.only(top: 40.0),
            child: Column(
              children: [
                Text(
                    '${(100 - widget.trip.tripdiscount) / 100 * (widget.trip.tripprice)}\$',
                    style: TextStyle(fontSize: textlargefont + 20)),
                Text('${widget.trip.tripfrom} - ${widget.trip.tripto}',
                    style: TextStyle(fontSize: textlargefont)),
                Text('Travel time :${widget.trip.timeofarrival}',
                    style:
                        TextStyle(color: Colors.blue, fontSize: textlargefont)),
                Container(
                  width: screensize.width / 1.1,
                  margin: EdgeInsets.only(top: 45.0),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.0),
                      border:
                          Border.all(color: Theme.of(context).dividerColor)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 60,
                        padding: EdgeInsets.only(right: 15.0),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(15.0),
                                topRight: Radius.circular(15.0)),
                            color: Colors.black),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('  ${widget.trip.Airlinename}',
                                style: TextStyle(fontSize: textlargefont)),
                            CircleAvatar(
                              maxRadius: textmiddlefont,
                              minRadius: textmiddlefont,
                              backgroundImage:
                                  NetworkImage(widget.trip.Airlineimage),
                            )
                          ],
                        ),
                      ),
                      Text(
                          '\n     ${widget.trip.Traveltime}     ${widget.trip.tripfrom}',
                          style: TextStyle(fontSize: textlargefont)),
                      Text(
                          '        ${widget.trip.Travelhour}    Сапро 24 лAssete 125\n',
                          style: TextStyle(
                              color: Colors.grey, fontSize: textmiddlefont)),
                      Text(
                          '     ${widget.trip.timeofarrival}    ${widget.trip.tripto}',
                          style: TextStyle(fontSize: textlargefont)),
                      Text(
                          '        ${widget.trip.Arrivalhour}    Mar rechal Humberto Delegado\n',
                          style: TextStyle(
                              color: Colors.grey, fontSize: textmiddlefont)),
                      ListTile(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => Travel_details(widget.trip)));
                        },
                        title: Text('Show details',
                            style: TextStyle(
                                color: Colors.blue, fontSize: textlargefont)),
                        trailing: Icon(Icons.arrow_forward_ios, size: iconsize),
                      )
                    ],
                  ),
                ),
                ListTile(
                    title: Text('\n  Review your seat',
                        style: TextStyle(
                            fontSize: textlargefont,
                            fontWeight: FontWeight.bold))),
                Container(
                  width: screensize.width / 1.1,
                  margin: EdgeInsets.only(top: 30, bottom: 100),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.0),
                      border:
                          Border.all(color: Theme.of(context).dividerColor)),
                  child: Column(
                    children: [
                      ListTile(
                        title: Text('1 passenger :',
                            style: TextStyle(fontSize: textmiddlefont)),
                        trailing: SizedBox(
                          width: screensize.width / 8.3,
                          child: Row(
                            children: [
                              Icon(Icons.airline_seat_recline_normal,
                                  color: Colors.blue, size: iconsize),
                              Text('${widget.seat}',
                                  style: TextStyle(fontSize: textmiddlefont))
                            ],
                          ),
                        ),
                      ),
                      Divider(
                        color: Colors.grey,
                        thickness: 2,
                        endIndent: 50,
                        indent: 50,
                      ),
                      ListTile(
                        onTap: () => Navigator.pop(context),
                        title: Text(' Change seat',
                            style: TextStyle(
                                color: Colors.blue, fontSize: textlargefont)),
                        trailing: Icon(Icons.arrow_forward_ios, size: iconsize),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
