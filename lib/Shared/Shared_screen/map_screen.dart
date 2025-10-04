// ignore_for_file: deprecated_member_use

import 'package:adaptive_action_sheet/adaptive_action_sheet.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:second_project/Shared/Shared_screen/travel_details.dart';
import 'package:second_project/Controller/discover_controller.dart';
import 'package:second_project/Shared/Shared_screen/discover_screen.dart';
import 'package:second_project/Shared/Shared_widget/alert_widget.dart';
import 'package:second_project/Shared/Shared_widget/profile_picture.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/Shared/Shared_widget/share_widget.dart';
import 'package:second_project/Controller/buy_controller.dart';
import 'package:second_project/Controller/map_controller.dart';
import 'package:second_project/States/map_states.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart' as UrlLauncher;

class Map_screen extends StatefulWidget {
  const Map_screen({super.key});

  @override
  State<Map_screen> createState() => _Map_screenState();
}

class _Map_screenState extends State<Map_screen> {
  late GoogleMapController _controller;
  TextEditingController searchcontroller = TextEditingController();
  final _draggableController = DraggableScrollableController();
  bool? enablelocation;

  bool searched = false;
  List<Map<String, dynamic>> mapfav = [
    {'icon': Icons.home, 'name': 'Home'},
    {'icon': Icons.shopping_bag, 'name': 'Work'},
    {'icon': Icons.add, 'name': 'Add'},
  ];
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    return BlocBuilder<Mapcontroller, mapstates>(
      builder: (context, state) {
        return Scaffold(
          floatingActionButtonLocation:
              FloatingActionButtonLocation.miniCenterFloat,
          floatingActionButton: StreamBuilder(
            stream: Geolocator.getServiceStatusStream(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting)
                BlocProvider.of<Mapcontroller>(context).check();
              if ((snapshot.data == ServiceStatus.disabled &&
                      snapshot.connectionState == ConnectionState.active) ||
                  (!BlocProvider.of<Mapcontroller>(context).locationservice &&
                      snapshot.connectionState == ConnectionState.waiting)) {
                enablelocation = false;
                return Padding(
                  padding: const EdgeInsets.only(top: 50),
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: TextButton(
                      style: TextButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          fixedSize: Size(
                              screensize.width / 2, screensize.height / 22)),
                      onPressed: () => showDialog(
                        barrierDismissible: false,
                        context: context,
                        builder: (context) => AlertDialog(
                          insetPadding: EdgeInsets.symmetric(
                              horizontal: screensize.width / 5.8),
                          actionsPadding: EdgeInsets.all(0),
                          elevation: 3.0,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          title: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                textAlign: TextAlign.center,
                                'Maps works best with Location Services turned on.',
                                style: TextStyle(fontSize: textmiddlefont + 3),
                              ),
                              Text(
                                textAlign: TextAlign.center,
                                'You\'ll get turn-by-turn directions, estimated travel times, and improved search results when you turn on Location Services for Maps.',
                                style: TextStyle(fontSize: textmiddlefont),
                              )
                            ],
                          ),
                          actionsOverflowAlignment: OverflowBarAlignment.center,
                          actions: [
                            Divider(color: Colors.grey, height: 0),
                            TextButton(
                                style: TextButton.styleFrom(
                                    fixedSize: Size(screensize.width,
                                        screensize.height / 25)),
                                onPressed: () {
                                  Geolocator.openLocationSettings();
                                  Navigator.pop(context);
                                },
                                child: Text('Turn On in Settings',
                                    style:
                                        TextStyle(fontSize: textmiddlefont))),
                            Divider(color: Colors.grey, height: 0),
                            TextButton(
                                style: TextButton.styleFrom(
                                    fixedSize: Size(screensize.width,
                                        screensize.height / 25)),
                                onPressed: () => Navigator.pop(context),
                                child: Text('Keep Location Services Off',
                                    style: TextStyle(fontSize: textmiddlefont)))
                          ],
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(' Location Services is off ',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: textmiddlefont,
                                  fontWeight: FontWeight.bold)),
                          Icon(Icons.arrow_forward_ios,
                              size: 20, color: Colors.white)
                        ],
                      ),
                    ),
                  ),
                );
              } else {
                enablelocation = true;
                return SizedBox();
              }
            },
          ),
          body: Stack(
            fit: StackFit.expand,
            children: [
              GoogleMap(
                initialCameraPosition: CameraPosition(
                    target: BlocProvider.of<Mapcontroller>(context).latLng,
                    zoom: 10),
                mapType: MapType.normal,
                myLocationButtonEnabled: true,
                myLocationEnabled: true,
                zoomControlsEnabled: false,
                minMaxZoomPreference: MinMaxZoomPreference(4, 12),
                padding: EdgeInsets.fromLTRB(
                    5, 20, 5, map_screenbottompadding(screensize.height)),
                markers: BlocProvider.of<Mapcontroller>(context).markers,
                onMapCreated: (controller) {
                  _controller = controller;
                },
              ),
              DraggableScrollableSheet(
                snap: true,
                expand: false,
                controller: _draggableController,
                snapAnimationDuration: Duration(milliseconds: 150),
                initialChildSize: map_draggableheight(screensize.height),
                minChildSize: map_draggableheight(screensize.height),
                maxChildSize: 0.9,
                snapSizes: [
                  map_draggableheight(screensize.height),
                  screensize.height <= 732 ? 0.36 : 0.31,
                  0.9
                ],
                builder:
                    (BuildContext context, ScrollController scrollController) {
                  return Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            topRight: Radius.circular(10)),
                        color: Theme.of(context).scaffoldBackgroundColor),
                    child: SingleChildScrollView(
                      controller: scrollController,
                      physics: ClampingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Divider(
                            color: Colors.grey.shade400,
                            thickness: 6,
                            endIndent: screensize.width / 2.4,
                            indent: screensize.width / 2.4,
                          ),
                          mapcontaint(state is searchlocationErrorstate),
                          if (state is searchlocationErrorstate && searched)
                            Text('No matching places found',
                                style: TextStyle(fontSize: textmiddlefont)),
                          if (BlocProvider.of<Tripcontroller>(context)
                                  .search
                                  .isNotEmpty &&
                              state is searchlocationsuccessstate &&
                              searched)
                            successearch(),
                          if (state is searchlocationsuccessstate && searched)
                            addreess()
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget mapcontaint(bool notfound) {
    Size screensize = MediaQuery.of(context).size;
    double textlargeont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double textsmallfont = smalltext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    Tripcontroller tripcontroller = BlocProvider.of<Tripcontroller>(context);
    Mapcontroller mapcontroller = BlocProvider.of<Mapcontroller>(context);
    return !searched
        ? Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(10, 15, 10, 15),
                      child: Custom_filed(
                        fieldmodel(
                          hinttext: 'Search Maps',
                          icon: Icons.search,
                          controller: searchcontroller,
                          actiontype: TextInputAction.done,
                          onSubmit: (x) {
                            if (searchcontroller.text.isNotEmpty)
                              mapcontroller.Searchlocation(
                                      searchcontroller.text, _controller)
                                  .whenComplete(() {
                                tripcontroller
                                    .discoversearch(
                                        searchcontroller.text.trim())
                                    .whenComplete(() {
                                  searched = true;
                                  setState(() {});
                                });
                              });
                          },
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Profile_picture(
                        false, screensize.height / 20, screensize.height / 20),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('    Favorites',
                      style: TextStyle(fontSize: textmiddlefont)),
                  Text('More    ',
                      style: TextStyle(
                          color: Colors.blue, fontSize: textmiddlefont)),
                ],
              ),
              Container(
                height: screensize.height / 7,
                margin: EdgeInsets.only(left: 0, right: 15, bottom: 25),
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(10)),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.only(left: 10),
                  itemCount: mapfav.length,
                  itemBuilder: (context, index) => Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        maxRadius: iconSize(screensize.height) * 1.5,
                        minRadius: iconSize(screensize.height) * 1.5,
                        backgroundColor:
                            Theme.of(context).scaffoldBackgroundColor,
                        child: IconButton(
                            onPressed: () {},
                            icon: Icon(mapfav[index]['icon']),
                            color: Colors.blue,
                            iconSize: iconsize * 1.6),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                            bottom: mapfav[index]['name'] == 'Add' ? 13 : 0),
                        child: Text(mapfav[index]['name'],
                            style: TextStyle(fontSize: textmiddlefont)),
                      ),
                      if (mapfav[index]['name'] != 'Add')
                        Text('Add',
                            style: TextStyle(
                                color: Colors.grey, fontSize: textsmallfont))
                    ],
                  ),
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(
                    fixedSize:
                        Size(screensize.width / 1.1, screensize.height / 20)),
                onPressed: () {
                  if (enablelocation == true)
                    mapcontroller.Getuserlocation().whenComplete(() => Share.share(
                        'https://maps.apple.com/?ll=${mapcontroller.latLng.latitude},${mapcontroller.latLng.longitude}&q=${FirebaseAuth.instance.currentUser!.displayName != null ? FirebaseAuth.instance.currentUser!.displayName : 'Your%20Friend'}%E2%80%99s%20Location&t=m'));
                },
                child: Text('Share My Location',
                    style: TextStyle(
                        color: Colors.blue, fontSize: textmiddlefont + 2)),
              )
            ],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: ListTile(
                  title: Text('${searchcontroller.text}',
                      style: TextStyle(fontSize: textlargeont + 5)),
                  subtitle: Text(
                      notfound
                          ? ' 0 Found'
                          : 'Country: ${mapcontroller.placemark.country}',
                      style: TextStyle(fontSize: textmiddlefont)),
                ),
              ),
              Row(
                children: [
                  if (tripcontroller.search.length > 1 && !notfound)
                    TextButton(
                      style: TextButton.styleFrom(shape: CircleBorder()),
                      onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  Discover_screen(clearsearch: false))),
                      child: Icon(Icons.more_vert, size: iconsize),
                    ),
                  CircleAvatar(
                    child: Share_widget(false,
                        'https://maps.apple.com/?ll=${mapcontroller.latLng.latitude},${mapcontroller.latLng.longitude}&q=${searchcontroller.text}%E2%80%99s%20Location&t=m'),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(shape: CircleBorder()),
                    onPressed: () {
                      searched = false;
                      setState(() {});
                    },
                    child: Icon(Icons.close, size: iconsize),
                  )
                ],
              )
            ],
          );
  }

  successearch() {
    Size screensize = MediaQuery.of(context).size;
    double textlargeont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    Tripcontroller tripcontroller = BlocProvider.of<Tripcontroller>(context);
    buycontroller buycontroll = BlocProvider.of<buycontroller>(context);
    double size = screensize.width / 3.2;
    Color grey = MediaQuery.of(context).platformBrightness == Brightness.light
        ? Colors.grey.shade300
        : Colors.grey.shade900;
    _expand();
    for (int i = 0; i < tripcontroller.search.length;) {
      if (tripcontroller.search[i].userphone != '')
        size = screensize.width / 4.3;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                detail(Icons.directions, 'Diraction', Colors.blue, () {
                  alert_widget(
                      'Not available yet', Icons.error_outline, context);
                }, size),
                if (tripcontroller.search[i].userphone != '')
                  detail(Icons.call, 'Call', grey, () {
                    call(tripcontroller.search[i].userphone);
                  }, size),
                detail(Icons.airplane_ticket_outlined, 'Tickets', grey, () {
                  buycontroll
                      .getbooking(tripcontroller.search[i].tripid,
                          tripcontroller.search[i].Availablepassengers)
                      .whenComplete(
                    () {
                      if (buycontroll.availablebooking.isNotEmpty)
                        showMenu(
                          context: context,
                          position: RelativeRect.fill,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15)),
                          items: <PopupMenuEntry>[
                            for (int i = 0;
                                i < buycontroll.availablebooking.length;
                                i++)
                              PopupMenuItem(
                                enabled: false,
                                child: Text(buycontroll.availablebooking[i],
                                    style: TextStyle(fontSize: textmiddlefont)),
                              )
                          ],
                        );
                    },
                  );
                }, size),
                detail(Icons.more_horiz, 'More', grey, () {
                  double toppadding = screensize.height -
                      _draggableController.pixels +
                      map_driggablepadding(screensize.height);
                  showMenu(
                    context: context,
                    position: RelativeRect.fromLTRB(15, toppadding, 0, 0),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                    items: <PopupMenuEntry>[
                      PopupMenuItem(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Add to Guides        ',
                                style: TextStyle(fontSize: textmiddlefont)),
                            Icon(Icons.add_box_outlined, size: iconsize)
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Report an issue        ',
                                style: TextStyle(fontSize: textmiddlefont)),
                            Icon(
                              Icons.sms_failed_outlined,
                              size: iconsize,
                            )
                          ],
                        ),
                      )
                    ],
                  );
                }, size),
              ],
            ),
          ),
          Container(
            height: screensize.height / 4.2,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              physics: ClampingScrollPhysics(),
              padding: EdgeInsets.only(left: 10, right: 10),
              itemCount: tripcontroller.search[i].tripimage.length,
              itemBuilder: (context, index) => CachedNetworkImage(
                width: screensize.width / 2.3,
                imageUrl: tripcontroller.search[i].tripimage[index],
                progressIndicatorBuilder: (context, url, progress) =>
                    CircularProgressIndicator.adaptive(),
                errorWidget: (context, url, error) =>
                    Icon(Icons.error_outline, size: iconsize),
                imageBuilder: (context, imageProvider) => Container(
                  margin: EdgeInsets.only(right: 4),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                          image: imageProvider, fit: BoxFit.cover)),
                ),
              ),
            ),
          ),
          ListTile(
              title: Text('About', style: TextStyle(fontSize: textlargeont))),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
            child: Text('${tripcontroller.search[i].tripdescription}',
                style: TextStyle(fontSize: textmiddlefont)),
          ),
          ListTile(
              title: Text('Good to know',
                  style: TextStyle(fontSize: textlargeont))),
          goodtoknow(Icons.accessible, 'Accessibilty Features'),
          goodtoknow(Icons.accessible, 'Accessible Ramps and Doors'),
          goodtoknow(Icons.groups, 'Good for Groubs'),
          goodtoknow(Icons.payment, 'Accepts Credit Cards'),
          goodtoknow(Icons.paypal, 'Contactless Payments'),
          ListTile(
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          Travel_details(tripcontroller.search[i]))),
              title: Text('Details', style: TextStyle(fontSize: textlargeont)),
              trailing:
                  Text('More', style: TextStyle(fontSize: textmiddlefont))),
          if (tripcontroller.search[i].userphone != '')
            Container(
              margin: EdgeInsets.only(left: 15, right: 15),
              decoration:
                  BoxDecoration(borderRadius: BorderRadius.circular(10)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(
                      onTap: () => call(tripcontroller.search[i].userphone),
                      title: Text('Phone',
                          style: TextStyle(
                              color: Colors.grey, fontSize: textmiddlefont)),
                      subtitle: Text(tripcontroller.search[i].userphone,
                          style: TextStyle(color: Colors.blue))),
                  Divider(color: Colors.grey, indent: 20, endIndent: 20),
                ],
              ),
            ),
        ],
      );
    }
  }

  addreess() {
    Size screensize = MediaQuery.of(context).size;
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    return Container(
      margin: EdgeInsets.only(left: 15, right: 15),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Address',
              style: TextStyle(color: Colors.grey, fontSize: textmiddlefont)),
          SizedBox(
            width: screensize.width / 3.2,
            child: Text('${BlocProvider.of<Mapcontroller>(context).address}',
                style: TextStyle(fontSize: textmiddlefont)),
          ),
          Divider(color: Colors.grey, indent: 20, endIndent: 20),
          Text('Coordinates',
              style:
                  TextStyle(color: Colors.grey, fontSize: textmiddlefont + 2)),
          Text(
              '${BlocProvider.of<Mapcontroller>(context).latLng.latitude}° N, ${BlocProvider.of<Mapcontroller>(context).latLng.longitude}° E',
              style: TextStyle(fontSize: textmiddlefont))
        ],
      ),
    );
  }

  void _expand() {
    _draggableController.animateTo(0.9,
        duration: const Duration(milliseconds: 150), curve: Curves.bounceOut);
  }

  detail(IconData icon, String name, Color colordata,
      void Function()? onPressed, double size) {
    Size screensize = MediaQuery.of(context).size;
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return TextButton(
      style: TextButton.styleFrom(
          backgroundColor: colordata,
          fixedSize: Size(
              size,
              screensize.height <= 732.0
                  ? screensize.height / 12
                  : screensize.height / 14),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
      onPressed: onPressed,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Icon(icon,
              color: name == 'Diraction' ? Colors.white : Colors.blue,
              size: iconsize),
          Text(name,
              style: TextStyle(
                  color: name == 'Diraction' ? Colors.white : Colors.blue,
                  fontSize: textmiddlefont))
        ],
      ),
    );
  }

  call(String phonenumber) {
    Size screensize = MediaQuery.of(context).size;
    double textlargeont = largetext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return showAdaptiveActionSheet(
        androidBorderRadius: 10,
        bottomSheetColor: Theme.of(context).scaffoldBackgroundColor,
        context: context,
        actions: <BottomSheetAction>[
          BottomSheetAction(
            leading: Icon(Icons.call, color: Colors.blue, size: iconsize),
            title: Align(
              child: Text('Call ${phonenumber}        ',
                  style: TextStyle(color: Colors.blue, fontSize: textlargeont)),
            ),
            onPressed: (context) => UrlLauncher.launch("tel://${phonenumber}"),
          ),
          BottomSheetAction(
            leading: Icon(
              Icons.wechat,
              color: Colors.blue,
              size: iconSize(screensize.height),
            ),
            title: Align(
              child: Text('Message ${phonenumber}      ',
                  style: TextStyle(color: Colors.blue, fontSize: textlargeont)),
            ),
            onPressed: (context) async {
              Navigator.pop(context);
              await UrlLauncher.canLaunchUrl(
                      Uri.parse("whatsapp://send?phone=${phonenumber}"))
                  ? UrlLauncher.launch("whatsapp://send?phone=${phonenumber}")
                  : alert_widget(
                      'You do not have the WhatsApp application install it !',
                      Icons.error_outline,
                      context);
            },
          )
        ],
        cancelAction: CancelAction(title: Text('Cancel')));
  }

  goodtoknow(IconData icon, String address) {
    return Padding(
      padding: const EdgeInsets.only(top: 2, left: 10),
      child: Row(
        children: [
          Icon(icon, size: iconSize(MediaQuery.of(context).size.height)),
          Text('  ${address}',
              style: TextStyle(
                  fontSize: middletext(MediaQuery.of(context).size.height)))
        ],
      ),
    );
  }
}
