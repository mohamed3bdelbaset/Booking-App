import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:second_project/Controller/acebus_controller.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Model/buy_model.dart';
import 'package:second_project/States/buy_states.dart';

class buycontroller extends Cubit<buystates> {
  buycontroller() : super(initialbuystates());

  List _allbooking = [];
  List _booking = [];
  List get booking => _booking;
  List _availablebooking = [];
  List get availablebooking => _availablebooking;
  String user = '';

  Future<void> getbooking(String tripid, int seats) async {
    user = '';
    _booking.clear();
    _allbooking.clear();
    _availablebooking.clear();
    emit(getbuyloadingstates());
    try {
      http.Response res =
          await http.get(Uri.parse('$domainadress/booking.json'));
      Map data = json.decode(res.body);
      if (res.statusCode == 200) {
        for (int i = 1; i < seats + 1; i++) _allbooking.add('a${i}');
        data.forEach((key, value) {
          if (tripid == value['tripid']) {
            _booking.add(value['seat']);
            user = value['userid'];
          }
          _availablebooking =
              _allbooking.toSet().difference(_booking.toSet()).toList();
        });
        emit(getbuysuccesstates());
      } else {
        emit(getbuyErrorstates());
      }
    } catch (e) {
      emit(getbuyErrorstates());
    }
  }

  Future<void> addbooking(buymodel model, int seats) async {
    emit(addbuyloadingstates());
    try {
      Map senddata = {
        "tripid": model.tripid,
        "userid": UserId,
        "seat": model.seat
      };
      http.Response res = await http.post(
          Uri.parse('${domainadress}/booking.json'),
          body: json.encode(senddata));
      Map data = json.decode(res.body);
      if (res.statusCode == 200) {
        data['tripid'] = model.buyid;
        getbooking(model.tripid, seats);
        emit(addbuysuccesstates());
      } else {
        emit(addbuyErrorstates());
      }
    } catch (e) {
      emit(addbuyErrorstates());
    }
  }
}
