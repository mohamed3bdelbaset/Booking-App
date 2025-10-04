import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:second_project/Controller/acebus_controller.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Model/payment_model.dart';
import 'package:second_project/States/payment_states.dart';

class paymentcontroller extends Cubit<paymentstates> {
  paymentcontroller() : super(initialpaymentstate()) {
    getpayment();
  }
  List<paymentmodel> _payment = [];
  List<paymentmodel> get payment => _payment;

  Future<void> getpayment() async {
    emit(getpaymentloadingstate());
    try {
      http.Response res =
          await http.get(Uri.parse('$domainadress/payment.json'));
      Map data = json.decode(res.body);
      if (res.statusCode == 200) {
        _payment.clear();
        data.forEach((key, value) {
          if (value['user'] == UserId) {
            _payment.add(paymentmodel(
                paymentid: key,
                user: value['user'],
                cardnumber: value['cardnumber'],
                cvv: value['cvv'],
                vailduntil: value['vailduntil']));
          }
        });
        emit(getpaymentsuccessstate());
      } else {
        emit(getpaymentErrorstate());
      }
    } catch (e) {
      emit(getpaymentErrorstate());
    }
  }

  Future<void> addpayment(paymentmodel payment) async {
    emit(addpaymentloadingstate());
    try {
      Map sendata = {
        'user': UserId,
        'cardnumber': payment.cardnumber,
        'cvv': payment.cvv,
        'vailduntil': payment.vailduntil
      };
      http.Response res = await http.post(
          Uri.parse('$domainadress/payment.json'),
          body: json.encode(sendata));
      if (res.statusCode == 200) {
        Map data = json.decode(res.body);
        data['paymentid'] = payment.paymentid;
        _payment.add(payment);
        emit(addpaymentsuccessstate());
      } else {
        emit(addpaymentErrorstate());
      }
    } catch (e) {
      emit(addpaymentErrorstate());
    }
  }

  Future<void> deletepayment(paymentmodel paymentmodel) async {
    emit(deletepaymentloadingstate());
    try {
      http.Response res = await http.delete(
          Uri.parse('$domainadress/payment/${paymentmodel.paymentid}.json'));
      if (res.statusCode == 200) {
        for (int i = 0; i < payment.length;) {
          if (paymentmodel.paymentid == payment[i].paymentid) {
            _payment.removeAt(i);
          }
          break;
        }
        emit(deletepaymentsuccessstate());
      } else {
        emit(deletepaymentErrorstate());
      }
    } catch (e) {
      emit(deletepaymentErrorstate());
    }
  }
}
