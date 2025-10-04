import 'dart:convert';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:second_project/Controller/acebus_controller.dart';
import 'package:second_project/Model/discover_model.dart';
import 'package:second_project/States/discover_state.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';

class Tripcontroller extends Cubit<Tripstates> {
  Tripcontroller() : super(initialTripstate()) {
    gettrip();
  }

  List<tripmodel> _trip = [];
  List<tripmodel> get trip => _trip.reversed.toList();
  List<tripmodel> _searchtrip = [];
  List<tripmodel> get search => _searchtrip;
  List<tripmodel> _elsesearchtrip = [];
  List<tripmodel> get elsesearch => _elsesearchtrip;
  List<tripmodel> _usertrip = [];
  List<tripmodel> get usertrip => _usertrip.reversed.toList();
  List<tripmodel> _discount = [];
  List<tripmodel> get discount => _discount.reversed.toList();
  Edittripmodel? edittripmodel;

  Future<void> gettrip() async {
    if (_trip.isEmpty) emit(GetTripLoadingstate());
    try {
      http.Response res = await http.get(Uri.parse('$domainadress/trip.json'));
      Map data = json.decode(res.body);
      if (res.statusCode == 200) {
        _trip.clear();
        _usertrip.clear();
        _discount.clear();
        data.forEach((key, value) {
          int triphours = value['Travelhour'].toString().contains('am')
              ? int.parse(value['Travelhour'].substring(0, 2))
              : int.parse(value['Travelhour'].substring(0, 2)) + 12;
          DateTime dateTime = DateTime.parse(value['TravelTime'])
              .add(Duration(hours: triphours));
          tripmodel trip = tripmodel.fromjson(key, value);
          if (trip.tripdiscount > 10 && dateTime.isAfter(DateTime.now())) {
            _discount.add(trip);
            _discount.sort((a, b) => a.tripdiscount.compareTo(b.tripdiscount));
          }
          if (trip.User == UserId) {
            _usertrip.add(trip);
          }
          if (dateTime.isAfter(DateTime.now())) _trip.add(trip);
        });
        emit(GetTripsuccsesstate());
      } else {
        emit(GetTripErrorstate());
      }
    } catch (e) {
      emit(GetTripErrorstate());
    }
  }

  Future<void> addtrip(tripmodel trip) async {
    emit(addtriploadingstate());
    try {
      Map senddata = {
        'User': UserId,
        'Username': FirebaseAuth.instance.currentUser!.displayName == null
            ? ''
            : '${FirebaseAuth.instance.currentUser!.displayName}',
        'Userphone': FirebaseAuth.instance.currentUser!.phoneNumber == null
            ? ''
            : '${FirebaseAuth.instance.currentUser!.phoneNumber}',
        'Userphoto': FirebaseAuth.instance.currentUser!.photoURL == null
            ? ''
            : '${FirebaseAuth.instance.currentUser!.photoURL}',
        'Arrivalhour': trip.Arrivalhour,
        'Travelhour': trip.Travelhour,
        'TripName': trip.tripName,
        'Airlineimage': trip.Airlineimage,
        'Airlinename': trip.Airlinename,
        'TravelTime': trip.Traveltime,
        'TimeofArrival': trip.timeofarrival,
        'tripescription': trip.tripdescription,
        'tripimage': trip.tripimage,
        'tripprice': trip.tripprice,
        'tripdiscount': trip.tripdiscount,
        'Tripfrom': trip.tripfrom,
        'Tripto': trip.tripto,
        'Availablepassengers': trip.Availablepassengers,
      };
      http.Response res = await http.post(Uri.parse('$domainadress/trip.json'),
          body: json.encode(senddata));
      Map data = json.decode(res.body);
      if (res.statusCode == 200) {
        data['tripid'] = trip.tripid;
        _trip.add(trip);
        _usertrip.add(trip);
        emit(addtripsuccesstate());
      } else {
        emit(addtripErrorstate());
      }
    } catch (e) {
      emit(addtripErrorstate());
    }
  }

  Future<void> deletetrip(tripmodel tripmodel) async {
    emit(deletetriploadingstate());
    try {
      http.Response res = await http
          .delete(Uri.parse('$domainadress/trip/${tripmodel.tripid}.json'));
      if (res.statusCode == 200) {
        for (int i = 0; i < trip.length;) {
          if (tripmodel.tripid == _trip[i].tripid) {
            _trip.removeAt(i);
          }
          break;
        }
        emit(deletetripsuccesstate());
      } else {
        emit(deletetripErrorstate());
      }
    } catch (e) {
      emit(deletetripErrorstate());
    }
  }

  Future<void> searchtrip(String first, String second, String dataa) async {
    _searchtrip.clear();
    _elsesearchtrip.clear();
    emit(searchtriploadingstate());
    try {
      http.Response res = await http.get(Uri.parse('$domainadress/trip.json'));
      Map data = json.decode(res.body);
      if (res.statusCode == 200) {
        data.forEach((key, value) {
          // ignore: unused_local_variable
          var dd = '2023-01-06';
          if ((value['Tripfrom'].toLowerCase().contains(first.toLowerCase())) &&
              (value['Tripto'].toLowerCase().contains(second.toLowerCase())) &&
              (dataa == value['TravelTime'])) {
            _searchtrip.add(tripmodel.fromjson(key, value));
          } else if (('${value['Tripfrom'].toLowerCase()}'
                  .contains(first.toLowerCase())) &&
              (value['Tripto'].toLowerCase().contains(second.toLowerCase())) &&
              (dataa != value['TravelTime'])) {
            _elsesearchtrip.add(tripmodel.fromjson(key, value));
          }
        });
        emit(searchtripsuccesstate());
      } else {
        emit(searchtripErrorstate());
      }
    } catch (e) {
      debugger();
      emit(searchtripErrorstate());
    }
  }

  Future<void> discoversearch(String name) async {
    emit(discoversearchloadingstate());
    try {
      _searchtrip.clear();
      _trip.forEach((element) {
        if ('${element.tripName.trim().toLowerCase()}'
                .contains(name.toLowerCase()) ||
            '${element.Airlinename.trim().toLowerCase()}'
                .contains(name.toLowerCase()) ||
            '${element.username.trim().toLowerCase()}'
                .contains(name.toLowerCase()) ||
            '${element.tripto.trim().toLowerCase()}'
                .contains(name.toLowerCase())) {
          _searchtrip.add(element);
        }
      });
      emit(discoversearchsuccesstate());
    } catch (e) {
      emit(discoversearchErrorstate());
    }
  }

  void prepareeditscreen(tripmodel trip) {
    Edittripmodel edit = Edittripmodel(
        airlinecontroller: TextEditingController(text: trip.Airlinename),
        arrivalhourcontroller: TextEditingController(text: trip.Arrivalhour),
        descriptioncontroller:
            TextEditingController(text: trip.tripdescription),
        discountcontroller:
            TextEditingController(text: trip.tripdiscount.toString()),
        fromcontroller: TextEditingController(text: trip.tripfrom),
        passengerscontroller:
            TextEditingController(text: trip.Availablepassengers.toString()),
        pricecontroller: TextEditingController(text: trip.tripprice.toString()),
        timeoftravilcontroller: TextEditingController(text: trip.timeofarrival),
        tocontroller: TextEditingController(text: trip.tripto),
        travelhourcontroller: TextEditingController(text: trip.Travelhour),
        traveltimecontroller: TextEditingController(text: trip.Traveltime),
        tripnamecontroller: TextEditingController(text: trip.tripName));
    edittripmodel = edit;
  }

  Future<void> edittrip(tripmodel trip) async {
    emit(edittriploadingstate());
    try {
      Map senddata = {
        'User': UserId,
        'Username': FirebaseAuth.instance.currentUser!.displayName == null &&
                trip.username == ''
            ? ''
            : '${FirebaseAuth.instance.currentUser!.displayName}',
        'Userphone': FirebaseAuth.instance.currentUser!.phoneNumber == null &&
                trip.userphone == ''
            ? ''
            : '${FirebaseAuth.instance.currentUser!.phoneNumber}',
        'Userphoto': FirebaseAuth.instance.currentUser!.photoURL == null &&
                trip.userphoto == ''
            ? ''
            : '${FirebaseAuth.instance.currentUser!.photoURL}',
        'Arrivalhour': trip.Arrivalhour,
        'Travelhour': trip.Travelhour,
        'TripName': trip.tripName,
        'Airlineimage': trip.Airlineimage,
        'Airlinename': trip.Airlinename,
        'TravelTime': trip.Traveltime,
        'TimeofArrival': trip.timeofarrival,
        'tripescription': trip.tripdescription,
        'tripimage': trip.tripimage,
        'tripprice': trip.tripprice,
        'tripdiscount': trip.tripdiscount,
        'Tripfrom': trip.tripfrom,
        'Tripto': trip.tripto,
        'Availablepassengers': trip.Availablepassengers,
      };
      http.Response res = await http.put(
          Uri.parse('$domainadress/trip/${trip.tripid}.json'),
          body: json.encode(senddata));
      if (res.statusCode == 200) {
        emit(edittripsuccesstate());
      } else {
        emit(edittripErrorstate());
      }
    } catch (e) {
      emit(edittripErrorstate());
    }
  }

  Future<void> notification_road(String tripid) async {
    emit(notificationroadloadingstate());
    try {
      http.Response res = await http.get(Uri.parse('$domainadress/trip.json'));
      Map data = json.decode(res.body);
      if (res.statusCode == 200) {
        _searchtrip.clear();
        data.forEach((key, value) {
          if (key == tripid) {
            _searchtrip.add(tripmodel.fromjson(key, value));
          }
        });
        emit(notificationroadsuccesstate());
      } else {
        emit(notificationroadErrorstate());
      }
    } catch (e) {
      emit(notificationroadErrorstate());
    }
  }
}
