import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:second_project/Controller/acebus_controller.dart';
import 'package:second_project/Model/acebus_model.dart';
import 'package:second_project/Model/categery_model.dart';
import 'package:second_project/States/category_states.dart';

class categerycontroller extends Cubit<categerystates> {
  categerycontroller() : super(initialcategerystates()) {
    getcategerys();
  }

  List<categerymodel> _categeries = [];
  List<categerymodel> get categeries => _categeries;

  List<ticketsmodel> _filtercategery = [];
  List<ticketsmodel> get filtercategery => _filtercategery;

  Future<void> getcategerys() async {
    if (_categeries.isEmpty) emit(getcategeriesloadingstates());
    try {
      http.Response res =
          await http.get(Uri.parse('$domainadress/category.json'));
      Map data = json.decode(res.body);

      if (res.statusCode == 200) {
        _categeries.clear();
        data.forEach((key, value) {
          _categeries.add(categerymodel(
              categeryid: key, categeryname: value['categeyname']));
        });
        emit(getcategeriessuccesstates());
      } else {
        emit(getcategeriesErrorstates());
      }
    } catch (e) {
      emit(getcategeriesErrorstates());
    }
  }

  Future<void> filter(
      categerymodel categery, List<ticketsmodel> tickets) async {
    _filtercategery.clear();
    emit(getfiltercategeriesloadingstates());
    for (ticketsmodel ticket in tickets) {
      if ((categery.categeryname == ticket.transportation ||
              categery.categeryname == 'All') &&
          DateTime.now()
              .isBefore(DateTime.parse(ticket.day).add(Duration(days: 1)))) {
        _filtercategery.add(ticket);
      }

      emit(getfiltercategeriessuccesstates());
    }
  }
}
