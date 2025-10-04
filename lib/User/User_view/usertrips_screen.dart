// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:second_project/Shared/Shared_screen/travel_details.dart';
import 'package:second_project/Controller/discover_controller.dart';
import 'package:second_project/States/discover_state.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';

class Usertrips_screen extends StatefulWidget {
  const Usertrips_screen({super.key});

  @override
  State<Usertrips_screen> createState() => _Usertrips_screenState();
}

class _Usertrips_screenState extends State<Usertrips_screen> {
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    Tripcontroller controller = BlocProvider.of<Tripcontroller>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        iconTheme: IconThemeData(size: iconsize),
        centerTitle: true,
        title: Text('Your Trips', style: TextStyle(fontSize: textlargefont)),
      ),
      body: BlocBuilder<Tripcontroller, Tripstates>(
        builder: (context, state) {
          if (controller.usertrip.isEmpty) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                    maxRadius: iconsize * 2.5,
                    minRadius: iconsize * 2.5,
                    backgroundColor: Colors.transparent,
                    backgroundImage: AssetImage('assets/emptylist.png')),
                Padding(
                  padding: EdgeInsets.only(
                      left: screensize.width / 5,
                      right: screensize.width / 5,
                      bottom: 8),
                  child: Text('You haven\'t made any Trips',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: textlargefont * 1.4,
                          fontWeight: FontWeight.w600)),
                ),
                Text('When you create a trips, it\'ll show up here',
                    style:
                        TextStyle(color: Colors.grey, fontSize: textmiddlefont))
              ],
            );
          } else {
            return Container(
              height: screensize.height,
              child: ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: controller.usertrip.length,
                itemBuilder: (context, index) => InkWell(
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) =>
                              Travel_details(controller.usertrip[index]))),
                  child: Container(
                    height: screensize.height / 3,
                    width: screensize.width / 3,
                    margin: EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        image: DecorationImage(
                            image: NetworkImage(
                                controller.usertrip[index].tripimage[0]),
                            fit: BoxFit.fill)),
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      height: screensize.height / 18,
                      width: screensize.width / 1.2,
                      margin: EdgeInsets.only(bottom: 10.0),
                      decoration: BoxDecoration(
                          color: Theme.of(context).scaffoldBackgroundColor),
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${controller.usertrip[index].tripName}',
                            style: TextStyle(
                                fontSize: textmiddlefont,
                                fontWeight: FontWeight.bold),
                          ),
                          Text(
                              '${controller.usertrip[index].tripfrom},${controller.usertrip[index].tripto}',
                              style: TextStyle(fontSize: textmiddlefont))
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
