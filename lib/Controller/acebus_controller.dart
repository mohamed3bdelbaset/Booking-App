import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:second_project/States/acebus_states.dart';
import 'package:second_project/Model/acebus_model.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';

final String domainadress =
    'https://secondproject-372210-default-rtdb.firebaseio.com';

class ticketscontroller extends Cubit<Ticketsstates> {
  ticketscontroller() : super(initialTicketsstates()) {
    getTickets();
  }

  List<ticketsmodel> _normaltickets = [];
  List<ticketsmodel> get normalticket => _normaltickets;
  List<ticketsmodel> _specialtickets = [];
  List<ticketsmodel> get special => _specialtickets;
  List<ticketsmodel> _tickets = [];
  List<ticketsmodel> get tickets => _tickets;
  List<ticketsmodel> _usertickets = [];
  List<ticketsmodel> get usertickets => _usertickets;

  Future<void> getTickets() async {
    if (_tickets.isEmpty) emit(GetTicketslodingstate());
    try {
      http.Response res =
          await http.get(Uri.parse('$domainadress/ticket.json'));
      Map data = json.decode(res.body);

      if (res.statusCode == 200) {
        _tickets.clear();
        _normaltickets.clear();
        _specialtickets.clear();
        _usertickets.clear();
        data.forEach((key, value) {
          int triphours = value['Travel time'].toString().contains('am')
              ? int.parse(value['Travel time'].substring(0, 2))
              : int.parse(value['Travel time'].substring(0, 2)) + 12;
          DateTime dateTime =
              DateTime.parse(value['day']).add(Duration(hours: triphours));
          if (value['User'] == UserId) {
            _usertickets.add(ticketsmodel.fromjson(key, value));
          }
          if (value['Price'] <= 20.0 && dateTime.isAfter(DateTime.now())) {
            _specialtickets.add(ticketsmodel.fromjson(key, value));
            _specialtickets.sort((a, b) => double.parse(a.Price.toString())
                .compareTo(double.parse(b.Price.toString())));
          } else if (value['Price'] >= 20.0 &&
              dateTime.isAfter(DateTime.now())) {
            _normaltickets.add(ticketsmodel.fromjson(key, value));
          }
          if (dateTime.isAfter(DateTime.now()))
            _tickets.add(ticketsmodel.fromjson(key, value));
        });
        emit(GetTicketssucssesstate());
      } else
        emit(GetTicketsErrorstate());
    } catch (e) {
      emit(GetTicketsErrorstate());
    }
  }

  Future<void> addTickets(ticketsmodel ticket) async {
    emit(AddTicketslodingstate());
    try {
      Map senddata = {
        'User': UserId,
        'Distance': ticket.Distance,
        'Duration of travel': ticket.Durationoftravel,
        'From': ticket.From,
        'Price': ticket.Price,
        'Time of arrival': ticket.Timeofarrival,
        'To': ticket.To,
        'Travel time': ticket.Traveltime,
        'transportation ': ticket.transportation,
        'day': ticket.day,
        "oneway": ticket.oneway
      };
      http.Response res = await http.post(
          Uri.parse('$domainadress/ticket.json'),
          body: json.encode(senddata));
      Map data = json.decode(res.body);
      if (res.statusCode == 200) {
        data['ticketid'] = ticket.ticketid;
        _tickets.add(ticket);
        getTickets();
        emit(AddTicketssucssesstate());
      } else {
        emit(AddTicketsErrorstate());
      }
    } catch (e) {
      emit(AddTicketsErrorstate());
    }
  }
}
