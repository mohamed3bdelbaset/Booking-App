import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:second_project/Shared/Shared_screen/edit_screen.dart';
import 'package:second_project/Controller/discover_controller.dart';
import 'package:second_project/Model/discover_model.dart';
import 'package:second_project/States/discover_state.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
//import 'package:second_project/Shared/Shared_screen/activity_screen.dart';
import 'package:second_project/Shared/Shared_widget/alert_widget.dart';
import 'package:second_project/Controller/buy_controller.dart';
import 'package:second_project/Shared/Shared_screen/choose_seat.dart';
import 'package:url_launcher/url_launcher.dart' as UrlLauncher;

import '../Shared_widget/responsive_widget.dart';

// ignore: must_be_immutable
class Travel_details extends StatefulWidget {
  tripmodel trip;
  Travel_details(this.trip, {super.key});

  @override
  State<Travel_details> createState() => _Travel_detailsState();
}

class _Travel_detailsState extends State<Travel_details> {
  bool isselected = false;
  bool completedtrip = false;
  @override
  void initState() {
    if (UserId != widget.trip.User && rate() >= 4.5 && tripslike) {
      NotificationWidget(widget.trip, '', 'This trip has been Recommended',
          Colors.green, context);
    }
    BlocProvider.of<buycontroller>(context)
        .getbooking(widget.trip.tripid, widget.trip.Availablepassengers)
        .whenComplete(() {
      completedtrip =
          BlocProvider.of<buycontroller>(context).availablebooking.isEmpty;
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double textsmallfont = smalltext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return BlocBuilder<Tripcontroller, Tripstates>(
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(size: iconsize),
          title:
              Text('travel_details', style: TextStyle(fontSize: textlargefont)),
          actions: [
            if (widget.trip.User == UserId)
              PopupMenuButton(
                elevation: 3.0,
                iconSize: iconsize,
                position: PopupMenuPosition.under,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                onSelected: (value) {
                  if (value == 'delete')
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                        title: Align(
                          alignment: Alignment.center,
                          child: Text('Are you sure want to delete your trip?',
                              style: TextStyle(fontSize: textmiddlefont)),
                        ),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextButton(
                              style: TextButton.styleFrom(
                                  fixedSize: Size(screensize.width / 2,
                                      screensize.height / 20)),
                              onPressed: () {
                                BlocProvider.of<Tripcontroller>(context)
                                    .deletetrip(widget.trip)
                                    .whenComplete(() =>
                                        BlocProvider.of<Tripcontroller>(context)
                                            .gettrip())
                                    .then((value) {
                                  Navigator.pop(context);
                                  Navigator.pop(context);
                                });
                              },
                              child: Text('delete trip',
                                  style: TextStyle(
                                      color: Colors.deepOrange,
                                      fontSize: textmiddlefont)),
                            ),
                            TextButton(
                              style: TextButton.styleFrom(
                                  fixedSize: Size(screensize.width / 2,
                                      screensize.height / 20)),
                              onPressed: () => Navigator.pop(context),
                              child: Text('Cancel',
                                  style: TextStyle(
                                      color: Colors.lightBlue,
                                      fontSize: textmiddlefont)),
                            )
                          ],
                        ),
                      ),
                    );
                  else if (value == 'booking')
                    showModalBottomSheet(
                      context: context,
                      elevation: 3.0,
                      showDragHandle: true,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                      builder: (context) => Container(
                        height: screensize.height / 3.8,
                        child: bookingdetail(),
                      ),
                    );
                },
                itemBuilder: (context) => <PopupMenuEntry>[
                  PopupMenuItem(
                    value: 'delete',
                    child: Text('Delete Trip',
                        style: TextStyle(fontSize: textmiddlefont)),
                  ),
                  PopupMenuItem(
                    value: 'booking',
                    child: Text('Booking details',
                        style: TextStyle(fontSize: textmiddlefont)),
                  )
                ],
              ),
          ],
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: widget.trip.User == UserId
            ? Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: TextButton(
                    style: TextButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        backgroundColor: Colors.grey,
                        fixedSize: Size(100, screensize.height / 15)),
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => Edit_scrren(widget.trip)));
                    },
                    child: Icon(Icons.edit,
                        color: Colors.black, size: iconsize + 10),
                  ),
                ),
              )
            : TextButton(
                style: TextButton.styleFrom(
                    backgroundColor: Colors.black,
                    fixedSize:
                        Size(screensize.width / 1.3, screensize.height / 15),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide())),
                onPressed: () {
                  if (!expire() && !completedtrip)
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => Seat_screen(widget.trip)));
                },
                child: Text(
                    expire()
                        ? 'Expire Traval'
                        : completedtrip
                            ? 'Completed Trip'
                            : 'Book Now',
                    style: TextStyle(
                        color: Colors.white, fontSize: textlargefont))),
        body: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CachedNetworkImage(
                height: screensize.height / 3,
                width: screensize.width / 1.030,
                imageUrl: widget.trip.tripimage[0],
                alignment: Alignment.center,
                errorWidget: (context, url, error) =>
                    Center(child: Icon(Icons.error_outline, size: iconsize)),
                imageBuilder: (context, imageProvider) => Container(
                  decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.only(bottomLeft: Radius.circular(30)),
                      image: DecorationImage(
                          image: imageProvider, fit: BoxFit.fill)),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20, top: 20),
                  child: Text(widget.trip.tripName,
                      style: TextStyle(
                          fontSize: textlargefont,
                          fontWeight: FontWeight.bold)),
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: TextButton(
                        onPressed: () {
                          setState(() {
                            isselected = false;
                          });
                        },
                        child: Text('Overview',
                            style: TextStyle(
                                color: isselected ? Colors.grey : Colors.blue,
                                fontSize: textmiddlefont)),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          isselected = true;
                        });
                      },
                      child: Text('Reviews',
                          style: TextStyle(
                              color: !isselected ? Colors.grey : Colors.blue,
                              fontSize: textmiddlefont)),
                    )
                  ],
                ),
                !isselected
                    ? Column(
                        children: [
                          Divider(endIndent: 40, indent: 40, thickness: 2),
                          Row(
                            children: [
                              section(
                                '${(0.17 * rate()).toStringAsFixed(3).substring(2)} RATINGS',
                                '${rate()}',
                                RatingBar(
                                  itemSize: textmiddlefont,
                                  initialRating: 5,
                                  ratingWidget: RatingWidget(
                                      full:
                                          Icon(Icons.star, color: Colors.black),
                                      half: Icon(Icons.star_half,
                                          color: Colors.black),
                                      empty: Icon(Icons.star_border)),
                                  onRatingUpdate: (rating) {
                                    print(rating);
                                  },
                                ),
                              ),
                              section(
                                  'TEMP',
                                  'Unknown',
                                  Icon(Icons.cloud,
                                      size: textmiddlefont,
                                      color: Colors.black)),
                              section(
                                  'DURATION',
                                  '${duration()}',
                                  Icon(Icons.timer,
                                      size: textmiddlefont,
                                      color: Colors.black))
                            ],
                          ),
                          ListTile(
                            subtitle: Text(widget.trip.tripdescription,
                                style: TextStyle(fontSize: textsmallfont)),
                          ),
                          if (widget.trip.User != UserId &&
                              widget.trip.userphone != '')
                            Container(
                              height: 115,
                              width: screensize.width / 1.2,
                              margin: EdgeInsets.all(15),
                              padding: EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20.0),
                                  border: Border.all(color: Colors.grey)),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CachedNetworkImage(
                                    imageUrl: widget.trip.userphoto != ''
                                        ? '${widget.trip.userphoto}'
                                        : 'https://w7.pngwing.com/pngs/77/883/png-transparent-backpacking-silhouette-silhouette-microphone-animals-backpack.png',
                                    alignment: Alignment.center,
                                    progressIndicatorBuilder:
                                        (context, url, progress) => Center(
                                            child: CircularProgressIndicator
                                                .adaptive()),
                                    errorWidget: (context, url, error) =>
                                        Center(
                                      child: Icon(Icons.error_outline,
                                          size: iconsize),
                                    ),
                                    imageBuilder: (context, imageProvider) =>
                                        CircleAvatar(
                                      backgroundImage: imageProvider,
                                      maxRadius: textlargefont + 2,
                                      minRadius: textlargefont + 2,
                                    ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text('    Travel Guide',
                                          style: TextStyle(
                                              fontSize: textmiddlefont)),
                                      Text(
                                          widget.trip.username != ''
                                              ? '   ${widget.trip.username}'
                                              : '   Guide Name',
                                          style: TextStyle(
                                              fontSize: textmiddlefont))
                                    ],
                                  ),
                                  IconButton(
                                    onPressed: () async {
                                      await UrlLauncher.canLaunchUrl(Uri.parse(
                                              "whatsapp://send?phone=${widget.trip.userphone}"))
                                          // ignore: deprecated_member_use
                                          ? UrlLauncher.launch(
                                              "whatsapp://send?phone=${widget.trip.userphone}")
                                          : alert_widget(
                                              'You do not have the WhatsApp application install it !',
                                              Icons.error_outline,
                                              context);
                                    },
                                    icon: Icon(
                                      Icons.email_outlined,
                                      size: iconsize + 5,
                                      color: Colors.blue,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      // ignore: deprecated_member_use
                                      UrlLauncher.launch(
                                          "tel://${widget.trip.userphone}");
                                    },
                                    icon: Icon(
                                      Icons.call_outlined,
                                      size: iconsize + 5,
                                      color: Colors.blue,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ListTile(
                            title: Text('Top Activity',
                                style: TextStyle(
                                    fontSize: textmiddlefont,
                                    fontWeight: FontWeight.bold)),
                            trailing: Text(
                              'view all   ',
                              style: TextStyle(
                                  color: Colors.blue, fontSize: textmiddlefont),
                            ),
                            onTap: () {
                              //Navigator.push(
                              //  context,
                              //MaterialPageRoute(
                              //  builder: (_) => Activity_screen()));
                            },
                          ),
                          Container(
                            height: screensize.height / 4.7,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20)),
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: widget.trip.tripimage.length,
                              itemBuilder: (context, index) =>
                                  CachedNetworkImage(
                                width: screensize.width / 2.5,
                                alignment: Alignment.center,
                                errorWidget: (context, url, error) => Center(
                                    child: Icon(Icons.error_outline,
                                        size: iconsize)),
                                imageUrl: widget.trip.tripimage[index],
                                imageBuilder: (context, imageProvider) =>
                                    Container(
                                  margin: EdgeInsets.fromLTRB(
                                      10, 10, index == 3 ? 10 : 0, 10),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      image: DecorationImage(
                                          image: imageProvider,
                                          fit: BoxFit.fill)),
                                  alignment: Alignment.bottomCenter,
                                  child: Container(
                                    margin: EdgeInsets.only(bottom: 10),
                                    height: 40,
                                    width: screensize.width / 2.8,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                        color: Colors.blueGrey),
                                    alignment: Alignment.center,
                                    child: Text('Activity ${index + 1}',
                                        style: TextStyle(
                                            fontSize: textsmallfont,
                                            color: Colors.white)),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            height: screensize.height / 2.5,
                            margin: EdgeInsets.all(20),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Text('airline company :  ',
                                        style: TextStyle(
                                            fontSize: textmiddlefont)),
                                    CachedNetworkImage(
                                      imageUrl: widget.trip.Airlineimage,
                                      alignment: Alignment.center,
                                      errorWidget: (context, url, error) =>
                                          Center(
                                        child: Icon(Icons.error_outline,
                                            size: iconsize),
                                      ),
                                      imageBuilder: (context, imageProvider) =>
                                          CircleAvatar(
                                              maxRadius: textsmallfont,
                                              minRadius: textsmallfont,
                                              backgroundImage: imageProvider),
                                    ),
                                    Text(
                                      '  ${widget.trip.Airlinename}',
                                      style: TextStyle(fontSize: textsmallfont),
                                    )
                                  ],
                                ),
                                Divider(color: Colors.grey, thickness: 2),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    details('Travel Time : ',
                                        '${widget.trip.Traveltime} ${DateFormat('EEEE').format(DateTime.parse(widget.trip.Traveltime)).substring(0, 3)}'),
                                    details('From : ', widget.trip.tripfrom)
                                  ],
                                ),
                                Divider(color: Colors.grey, thickness: 2),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    details('Time of arrival : ',
                                        '${widget.trip.timeofarrival} ${DateFormat('EEEE').format(DateTime.parse(widget.trip.timeofarrival)).substring(0, 3)}'),
                                    details('To : ', widget.trip.tripto)
                                  ],
                                ),
                                Divider(color: Colors.grey, thickness: 2),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    details('Travel Hour : ',
                                        widget.trip.Travelhour),
                                    details('Arrival Hour : ',
                                        widget.trip.Arrivalhour)
                                  ],
                                ),
                                Divider(color: Colors.grey, thickness: 2),
                                details('Trip Price : ',
                                    '${widget.trip.tripprice} \$'),
                                Divider(color: Colors.grey, thickness: 2),
                                details('Trip Discount : ',
                                    '${widget.trip.tripdiscount} %'),
                                Divider(color: Colors.grey, thickness: 2),
                              ],
                            ),
                          )
                        ],
                      )
                    : Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 40),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text('${rate()}',
                                        style: TextStyle(
                                            fontStyle: FontStyle.italic,
                                            fontSize: textlargefont + 25,
                                            fontWeight: FontWeight.bold)),
                                    Text('out of 5 ',
                                        style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: textmiddlefont)),
                                  ],
                                ),
                              ),
                              Container(
                                width: screensize.width / 1.5,
                                margin: EdgeInsets.only(top: 20, right: 15),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    ratesection(0, 0.17),
                                    ratesection(1, 0.12),
                                    ratesection(2, 0.04),
                                    ratesection(3, 0.02),
                                    ratesection(4, 0.01),
                                    Text(
                                        '   ${(0.17 * rate()).toStringAsFixed(3).substring(2)} RATINGS   ',
                                        style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: textmiddlefont))
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
              ],
            )
          ],
        ),
      ),
    );
  }

  expire() {
    if (DateTime.now().isBefore(DateTime.parse(widget.trip.Traveltime))) {
      return false;
    } else {
      return true;
    }
  }

  details(String title, String trailing) {
    return Row(
      children: [
        Text(title,
            style: TextStyle(
                fontSize: middletext(MediaQuery.of(context).size.height))),
        Text(trailing,
            style: TextStyle(
                fontSize: smalltext(MediaQuery.of(context).size.height)))
      ],
    );
  }

  section(String name, String data, Widget child) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 5, 15, 5),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            name,
            style: TextStyle(
                fontSize: middletext(MediaQuery.of(context).size.height)),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 5, bottom: 5),
            child: Text(
              data,
              style: TextStyle(
                  fontSize: middletext(MediaQuery.of(context).size.height),
                  fontWeight: FontWeight.bold),
            ),
          ),
          child
        ],
      ),
    );
  }

  duration() {
    double toDouble(TimeOfDay myTime) => myTime.hour + myTime.minute / 60.0;
    if (toDouble(TimeOfDay(
                hour: int.parse((widget.trip.Arrivalhour).substring(0, 2)),
                minute: int.parse((widget.trip.Arrivalhour).substring(3, 5)))) -
            toDouble(TimeOfDay(
                hour: int.parse((widget.trip.Travelhour).substring(0, 2)),
                minute: int.parse((widget.trip.Travelhour).substring(3, 5)))) <
        0) {
      return '${toDouble(TimeOfDay(hour: int.parse((widget.trip.Arrivalhour).substring(0, 2)), minute: int.parse((widget.trip.Arrivalhour).substring(3, 5)))) - toDouble(TimeOfDay(hour: int.parse((widget.trip.Travelhour).substring(0, 2)), minute: int.parse((widget.trip.Travelhour).substring(3, 5)))) + 12}'
              .substring(0, 3) +
          ' H';
    } else {
      return '${toDouble(TimeOfDay(hour: int.parse((widget.trip.Arrivalhour).substring(0, 2)), minute: int.parse((widget.trip.Arrivalhour).substring(3, 5)))) - toDouble(TimeOfDay(hour: int.parse((widget.trip.Travelhour).substring(0, 2)), minute: int.parse((widget.trip.Travelhour).substring(3, 5))))}'
              .substring(0, 3) +
          ' H';
    }
  }

  rate() {
    double ratenumber = 2.5;
    if (widget.trip.tripdiscount >= 20) ratenumber += 0.4;
    if (widget.trip.userphoto != '') ratenumber += 0.3;
    if (widget.trip.username != '') ratenumber += 0.3;
    if (widget.trip.userphone != '') ratenumber += 0.5;
    if (widget.trip.tripimage.length >= 4) ratenumber += 0.3;
    if (DateTime.parse(widget.trip.timeofarrival).day -
            DateTime.parse(widget.trip.Traveltime).day >=
        5) ratenumber += 0.5;
    if (!expire()) ratenumber += 0.5;
    return double.parse(ratenumber.toStringAsFixed(1));
  }

  ratesection(int data, double percent) {
    double width = MediaQuery.of(context).size.width;
    return LinearPercentIndicator(
      leading: Container(
        width: width <= 411 ? width / 5.4 : width / 6.3,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            for (int i = data; i < 5; i++)
              Icon(Icons.star,
                  size: iconSize(MediaQuery.of(context).size.height) - 10),
          ],
        ),
      ),
      progressColor: Colors.amber,
      percent: percent * rate(),
    );
  }

  bookingdetail() {
    Size screensize = MediaQuery.of(context).size;
    buycontroller controller = BlocProvider.of<buycontroller>(context);
    return Column(
      children: [
        ListTile(
          title: Text('All Seats',
              style: TextStyle(fontSize: middletext(screensize.height))),
          trailing: Text('${widget.trip.Availablepassengers}',
              style: TextStyle(fontSize: middletext(screensize.height))),
        ),
        ListTile(
          onTap: () {
            if (controller.booking.isNotEmpty)
              showMenu(
                context: context,
                position: RelativeRect.fill,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
                items: <PopupMenuEntry>[
                  for (int i = 0; i < controller.booking.length; i++)
                    PopupMenuItem(
                      child: Text(controller.booking[i],
                          style: TextStyle(
                              fontSize: middletext(screensize.height))),
                    )
                ],
              );
          },
          title: Text('Booked Seats',
              style: TextStyle(fontSize: middletext(screensize.height))),
          trailing: Text(
              '${BlocProvider.of<buycontroller>(context).booking.length}',
              style: TextStyle(fontSize: middletext(screensize.height))),
        ),
        ListTile(
          onTap: () {
            if (controller.availablebooking.isNotEmpty)
              showMenu(
                context: context,
                position: RelativeRect.fill,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
                items: <PopupMenuEntry>[
                  for (int i = 0; i < controller.availablebooking.length; i++)
                    PopupMenuItem(
                      child: Text(
                        controller.availablebooking[i],
                        style:
                            TextStyle(fontSize: middletext(screensize.height)),
                      ),
                    )
                ],
              );
          },
          title: Text('Available Seats',
              style: TextStyle(fontSize: middletext(screensize.height))),
          trailing: Text(
              '${BlocProvider.of<buycontroller>(context).availablebooking.length}',
              style: TextStyle(fontSize: middletext(screensize.height))),
        ),
      ],
    );
  }
}
