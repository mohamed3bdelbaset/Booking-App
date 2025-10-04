// ignore_for_file: deprecated_member_use

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:second_project/Shared/Shared_screen/travel_details.dart';
import 'package:second_project/Model/discover_model.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';

// ignore: must_be_immutable
class Discover_widget extends StatefulWidget {
  bool ishome;
  List<tripmodel> trip;
  Discover_widget(this.ishome, this.trip, {super.key});

  @override
  State<Discover_widget> createState() => _Discover_widgetState();
}

class _Discover_widgetState extends State<Discover_widget> {
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double textsmallfont = smalltext(MediaQuery.of(context).size.height);
    return Container(
      height: widget.ishome == true
          ? homepage_screendiscoverheight(screensize.height)
          : screensize.height,
      child: ListView.builder(
        scrollDirection:
            widget.ishome == true ? Axis.horizontal : Axis.vertical,
        itemCount: widget.trip.length,
        itemBuilder: (context, index) => InkWell(
          onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => Travel_details(widget.trip[index]))),
          child: CachedNetworkImage(
            height: widget.ishome == false ? screensize.height / 3 : 0,
            width: screensize.width / 1.8,
            imageUrl: widget.trip[index].tripimage[0],
            alignment: Alignment.center,
            errorWidget: (context, url, error) =>
                Center(child: Icon(Icons.error_outline)),
            imageBuilder: (context, imageProvider) => Container(
              margin: EdgeInsets.all(3),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image:
                      DecorationImage(image: imageProvider, fit: BoxFit.fill)),
              alignment: Alignment.bottomCenter,
              child: Container(
                height: homepage_screendiscoverheight(screensize.height) / 5,
                width: widget.ishome == true
                    ? screensize.width / 2.3
                    : screensize.width / 1.2,
                margin: EdgeInsets.only(bottom: 10.0),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Theme.of(context).scaffoldBackgroundColor),
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${widget.trip[index].tripName}',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: textmiddlefont),
                    ),
                    Text(
                        '${widget.trip[index].tripfrom},${widget.trip[index].tripto}',
                        style: TextStyle(fontSize: textsmallfont))
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
