import 'package:flutter/cupertino.dart';

class tripmodel {
  String tripName;
  String tripid;
  String Airlineimage;
  String Airlinename;
  String Traveltime;
  String timeofarrival;
  String tripdescription;
  List tripimage;
  double tripprice;
  int tripdiscount;
  String tripfrom;
  String tripto;
  int Availablepassengers;
  String Arrivalhour;
  String Travelhour;
  String User;
  String username;
  String userphone;
  String userphoto;
  tripmodel(
      {required this.Airlineimage,
      required this.Airlinename,
      required this.Availablepassengers,
      required this.Traveltime,
      required this.timeofarrival,
      required this.tripfrom,
      required this.tripto,
      required this.tripName,
      required this.tripdiscount,
      required this.tripdescription,
      required this.tripid,
      required this.tripimage,
      required this.tripprice,
      required this.Arrivalhour,
      required this.Travelhour,
      required this.User,
      required this.username,
      required this.userphone,
      required this.userphoto});
  factory tripmodel.fromjson(String id, Map data) {
    return tripmodel(
        Airlineimage: data['Airlineimage'],
        Airlinename: data['Airlinename'],
        Availablepassengers: data['Availablepassengers'],
        Traveltime: data['TravelTime'],
        timeofarrival: data['TimeofArrival'],
        tripfrom: data['Tripfrom'],
        tripto: data['Tripto'],
        tripName: data['TripName'],
        tripdiscount: data['tripdiscount'],
        tripdescription: data['tripescription'],
        tripid: id,
        tripimage: data['tripimage'],
        Arrivalhour: data['Arrivalhour'],
        Travelhour: data['Travelhour'],
        User: data['User'],
        username: data['Username'],
        userphone: data['Userphone'],
        userphoto: data['Userphoto'],
        tripprice: data['tripprice']);
  }
}

class Edittripmodel {
  TextEditingController tripnamecontroller;
  TextEditingController airlinecontroller;
  TextEditingController traveltimecontroller;
  TextEditingController timeoftravilcontroller;
  TextEditingController descriptioncontroller;
  TextEditingController fromcontroller;
  TextEditingController tocontroller;
  TextEditingController passengerscontroller;
  TextEditingController pricecontroller;
  TextEditingController discountcontroller;
  TextEditingController travelhourcontroller;
  TextEditingController arrivalhourcontroller;
  Edittripmodel({
    required this.airlinecontroller,
    required this.arrivalhourcontroller,
    required this.descriptioncontroller,
    required this.discountcontroller,
    required this.fromcontroller,
    required this.passengerscontroller,
    required this.pricecontroller,
    required this.timeoftravilcontroller,
    required this.tocontroller,
    required this.travelhourcontroller,
    required this.traveltimecontroller,
    required this.tripnamecontroller,
  });
}
