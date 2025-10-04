import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:second_project/Model/discover_model.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/Controller/map_controller.dart';
import 'package:second_project/Shared/Shared_screen/map_screen.dart';

// ignore: must_be_immutable
class Bookingresult_screen extends StatefulWidget {
  tripmodel trip;
  String seat;
  Bookingresult_screen(this.trip, this.seat, {super.key});

  @override
  State<Bookingresult_screen> createState() => _Bookingresult_screenState();
}

class _Bookingresult_screenState extends State<Bookingresult_screen> {
  File? pickedimage;
  late GoogleMapController _controller;
  @override
  void initState() {
    Future.delayed(
      Duration(milliseconds: 500),
      () {
        BlocProvider.of<Mapcontroller>(context)
            .Searchlocation(widget.trip.tripto, _controller);
      },
    );
    if (UserId != widget.trip.User && booking) {
      NotificationWidget(
          widget.trip,
          '@${widget.trip.User}',
          'You booked a flight to ${widget.trip.tripto} for the ${widget.trip.Traveltime} th at ${widget.trip.Travelhour} with seat ${widget.seat}',
          Colors.blue,
          context);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double textsmallfont = smalltext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0.0,
          iconTheme: IconThemeData(size: iconsize),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: screensize.width / 2.5,
                    width: screensize.width / 1.7,
                    margin: EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        image: DecorationImage(
                            image: AssetImage('assets/buy.png'),
                            fit: BoxFit.fill)),
                  ),
                  Container(
                    width: screensize.width / 2.5,
                    child: ListTile(
                      title: Text(
                        'Roat RNE-40230',
                        style: TextStyle(
                            fontSize: textlargefont,
                            fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        '2h 20m by irizar i6s\n30-64 years old',
                        style: TextStyle(fontSize: textmiddlefont),
                      ),
                    ),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: bookingresult_screenheight(screensize.height),
                    width: screensize.width / 2.2,
                    margin: EdgeInsets.only(left: 10, right: 10),
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all()),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Checked\nbaggage',
                          style: TextStyle(
                              fontSize: textlargefont,
                              fontWeight: FontWeight.bold),
                        ),
                        ListTile(
                          title: Row(
                            children: [
                              Icon(Icons.width_full_rounded,
                                  color: Colors.green, size: iconsize),
                              Text(
                                '   8 Kg',
                                style: TextStyle(
                                    fontSize: textmiddlefont,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          subtitle: Text('   22 X 42 cm',
                              style: TextStyle(fontSize: textmiddlefont)),
                        ),
                        ListTile(
                          title: Row(
                            children: [
                              Icon(Icons.propane_tank_outlined,
                                  color: Colors.green, size: iconsize),
                              Text('   15 Kg',
                                  style: TextStyle(
                                      fontSize: textmiddlefont,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                          subtitle: Text(
                            '   45 X 56 cm',
                            style: TextStyle(fontSize: textmiddlefont),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: bookingresult_screenheight(screensize.height),
                    width: screensize.width / 2.2,
                    margin: EdgeInsets.only(right: 10),
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all()),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          ' Add\n baggage\n',
                          style: TextStyle(
                              fontSize: textlargefont,
                              fontWeight: FontWeight.bold),
                        ),
                        TextButton(
                          onPressed: () async {
                            XFile? img = await ImagePicker()
                                .pickImage(source: ImageSource.camera);
                            setState(() {
                              if (img != null) {
                                pickedimage = File(img.path);
                              }
                            });
                          },
                          child: Icon(Icons.add),
                          style: TextButton.styleFrom(
                              fixedSize: Size(screensize.height / 15,
                                  screensize.height / 15),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  side: BorderSide(color: Colors.blue))),
                        ),
                        Text(
                          '\nIf you want to pack extra baggage, click here',
                          style: TextStyle(fontSize: textsmallfont),
                        )
                      ],
                    ),
                  )
                ],
              ),
              Padding(
                  padding: const EdgeInsets.only(top: 10, bottom: 25),
                  child: ListTile(
                    title: Text('Route Overview',
                        style: TextStyle(
                            fontSize: textlargefont,
                            fontWeight: FontWeight.bold)),
                  )),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: bookingresult_screenheight(screensize.height) - 80,
                    width: screensize.width / 2.2,
                    margin: EdgeInsets.only(left: 10, right: 10),
                    padding: EdgeInsets.fromLTRB(20, 20, 50, 20),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all()),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('On-time\narrivals',
                                style: TextStyle(fontSize: textmiddlefont)),
                            Icon(Icons.incomplete_circle_outlined,
                                size: iconsize + 10, color: Colors.blueGrey)
                          ],
                        ),
                        Text('\n96 %',
                            style: TextStyle(
                                color: Colors.blueGrey,
                                fontSize: textlargefont + 5)),
                      ],
                    ),
                  ),
                  Container(
                    height: bookingresult_screenheight(screensize.height) - 80,
                    width: screensize.width / 2.2,
                    margin: EdgeInsets.only(right: 10),
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all()),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Average\ndeley',
                                style: TextStyle(fontSize: textmiddlefont)),
                            Icon(Icons.incomplete_circle_outlined,
                                size: iconsize + 10,
                                color: Colors.deepOrangeAccent)
                          ],
                        ),
                        Text('\n4 min',
                            style: TextStyle(
                                color: Colors.deepOrangeAccent,
                                fontSize: textlargefont + 5)),
                      ],
                    ),
                  )
                ],
              ),
              ListTile(
                title: Text('\nAmount of Trips',
                    style: TextStyle(
                        fontSize: textlargefont, fontWeight: FontWeight.bold)),
                subtitle: Text('Last technical inspectico: 2 weeks ago',
                    style: TextStyle(fontSize: textsmallfont)),
                trailing: Text('\n104           ',
                    style: TextStyle(
                        fontSize: textmiddlefont, fontWeight: FontWeight.bold)),
              ),
              Row(
                children: [
                  Container(
                    height: screensize.height / 6,
                    width: screensize.width / 2,
                    margin: EdgeInsets.only(left: 15, bottom: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(),
                    ),
                    child: map(),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('  Map route',
                          style: TextStyle(fontSize: textlargefont)),
                      Text(
                          '\n   From ${widget.trip.tripfrom} To ${widget.trip.tripto}',
                          style: TextStyle(
                              color: Colors.grey, fontSize: textsmallfont)),
                      Text(
                        '   Date of this Flight , 1\n   ${widget.trip.Traveltime.substring(5)}, ${widget.trip.Arrivalhour}',
                        style: TextStyle(
                            color: Colors.grey, fontSize: textsmallfont),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ));
  }

  map() {
    return GoogleMap(
      zoomControlsEnabled: false,
      onTap: (argument) => Navigator.push(
          context, MaterialPageRoute(builder: (_) => Map_screen())),
      initialCameraPosition: CameraPosition(
          target: BlocProvider.of<Mapcontroller>(context).latLng, zoom: 8),
      mapType: MapType.normal,
      markers: BlocProvider.of<Mapcontroller>(context).markers,
      onMapCreated: (controller) {
        _controller = controller;
      },
    );
  }
}
