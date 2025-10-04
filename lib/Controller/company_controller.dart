import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:second_project/Controller/acebus_controller.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Model/company_model.dart';
import 'package:second_project/States/company_states.dart';

class companycontroller extends Cubit<companystates> {
  companycontroller() : super(initiailcompanystates()) {
    getrequsts();
  }

  List<companymodel> _company = [];
  List<companymodel> get company => _company;
  List<companymodel> _requst = [];
  List<companymodel> get requst => _requst;

  Future<void> getcompany() async {
    emit(getcompanyloadingstates());
    try {
      http.Response res =
          await http.get(Uri.parse('$domainadress/company.json'));
      Map data = json.decode(res.body);
      if (res.statusCode == 200) {
        _company.clear();
        data.forEach((key, value) {
          if (value['userid'] == UserId || UserId == admin) {
            _company.add(companymodel(
                companyid: key,
                userid: value['userid'],
                username: value['username']));
          }
        });
        emit(getcompanysuccesstates());
      } else {
        emit(getcompanyErrorstates());
      }
    } catch (e) {
      emit(getcompanyErrorstates());
    }
  }

  Future<void> addcompany(companymodel model) async {
    emit(addcompanyloadingstates());
    try {
      Map sendata = {"userid": model.userid, "username": model.username};
      http.Response res = await http.post(
          Uri.parse('$domainadress/company.json'),
          body: json.encode(sendata));
      if (res.statusCode == 200) {
        Map data = json.decode(res.body);
        data['companyid'] = model.companyid;
        _company.add(model);
        emit(addcompanysuccesstates());
      } else {
        emit(addcompanyErrorstates());
      }
    } catch (e) {
      emit(addcompanyErrorstates());
    }
  }

  Future<void> getrequsts() async {
    emit(getRequstloadingstates());
    try {
      http.Response res =
          await http.get(Uri.parse('$domainadress/requsts.json'));
      Map data = json.decode(res.body);
      if (res.statusCode == 200) {
        _requst.clear();
        data.forEach((key, value) {
          if (UserId == admin) {
            _requst.add(companymodel(
                companyid: key,
                userid: value['userid'],
                username: value['username']));
          }
        });
        emit(getRequstsuccesstates());
      } else {
        emit(getRequstErrorstates());
      }
    } catch (e) {
      emit(getRequstErrorstates());
    }
  }

  Future<void> addrequsts(companymodel model) async {
    emit(addRequstloadingstates());
    try {
      Map sendata = {"userid": model.userid, "username": model.username};
      http.Response res = await http.post(
          Uri.parse('$domainadress/requsts.json'),
          body: json.encode(sendata));
      if (res.statusCode == 200) {
        Map data = json.decode(res.body);
        data['companyid'] = model.companyid;
        _requst.add(model);
        emit(addRequstsuccesstates());
      } else {
        emit(addRequstErrorstates());
      }
    } catch (e) {
      emit(addRequstErrorstates());
    }
  }

  Future<void> deleterequsts(companymodel model) async {
    emit(addRequstloadingstates());
    try {
      http.Response res = await http
          .delete(Uri.parse('$domainadress/requsts/${model.companyid}.json'));
      if (res.statusCode == 200) {
        for (int i = 0; i < _requst.length;) {
          if (model.companyid == _requst[i].companyid) {
            _requst.removeAt(i);
          }
          break;
        }
        emit(addRequstsuccesstates());
      } else {
        emit(addRequstErrorstates());
      }
    } catch (e) {
      emit(addRequstErrorstates());
    }
  }
}
