import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:second_project/Controller/acebus_controller.dart';
import 'package:second_project/Model/notification_model.dart';
import 'package:second_project/States/notification_state.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';

class notificationcontroller extends Cubit<notificationstate> {
  notificationcontroller() : super(initialnotificationstate()) {
    getnotification();
  }

  List<notificationmodel> _notification = [];
  List<notificationmodel> get notification => _notification;
  List<notificationmodel> _newnotification = [];
  List<notificationmodel> get newnotification => _newnotification;

  Future<void> getnotification() async {
    if (_newnotification.isEmpty && _notification.isEmpty)
      emit(getnotificationloadingstate());
    try {
      http.Response res =
          await http.get(Uri.parse('${domainadress}/notification.json'));
      Map data = json.decode(res.body);
      if (res.statusCode == 200) {
        notification.clear();
        _newnotification.clear();
        data.forEach((key, value) {
          if (value['userid'] == UserId || value['userid'] == '') {
            if (datefilter(value['date'].toString()).toString().contains('m') ||
                datefilter(value['date'].toString()).toString().contains('s'))
              _newnotification.add(notificationmodel.fromjson(key, value));
            else
              _notification.add(notificationmodel.fromjson(key, value));
          }
        });
        emit(getnotificationsuccesstate());
      } else {
        emit(getnotificationErrorstate());
      }
    } catch (e) {
      emit(getnotificationErrorstate());
    }
  }

  Future<void> addnotification(notificationmodel notification) async {
    emit(addnotificationloadingstate());
    try {
      Map sendata = {
        "notificationid": notification.notificationid,
        "tripid": notification.tripid,
        "image": notification.image,
        "title": notification.title,
        "userid": notification.userid,
        "date": notification.date
      };
      http.Response res = await http.post(
          Uri.parse('${domainadress}/notification.json'),
          body: json.encode(sendata));
      Map data = json.decode(res.body);
      if (res.statusCode == 200) {
        data.forEach((key, value) {
          data['id'] = notification.id;
          if (value['userid'] == UserId || value['userid'] == '')
            _newnotification.add(notification);
        });
        getnotification();
        emit(addnotificationsuccesstate());
      } else {
        emit(addnotificationErrorstate());
      }
    } catch (e) {
      emit(addnotificationErrorstate());
    }
  }

  Future<void> deletenotification(notificationmodel notificationmodel) async {
    emit(deletenotificationloadingstate());
    try {
      http.Response res = await http.delete(
          Uri.parse('$domainadress/notification/${notificationmodel.id}.json'));
      if (res.statusCode == 200) {
        for (int i = 0; i < _notification.length;) {
          if (_notification[i].id == notificationmodel.id) {
            _notification.remove(i);
          }
          break;
        }
        for (int i = 0; i < _newnotification.length;) {
          if (_newnotification[i].id == notificationmodel.id) {
            _newnotification.remove(i);
          }
          break;
        }
        getnotification();
        emit(deletenotificationsuccesstate());
      } else {
        emit(deletenotificationErrorstate());
      }
    } catch (e) {
      emit(deletenotificationErrorstate());
    }
  }

  datefilter(String date) {
    DateTime date1 = DateTime.parse(date);
    if (DateTime.now().difference(date1).inSeconds < 60) {
      return 'Just now';
    } else if (DateTime.now().difference(date1).inMinutes < 60) {
      return '${DateTime.now().difference(date1).inMinutes}m';
    } else if (DateTime.now().difference(date1).inHours < 24) {
      return '${DateTime.now().difference(date1).inHours}h';
    } else if (DateTime.now().difference(date1).inDays < 7) {
      return '${DateTime.now().difference(date1).inDays}d';
    } else {
      return '${(DateTime.now().difference(date1).inDays / 7).floor()}w';
    }
  }
}
