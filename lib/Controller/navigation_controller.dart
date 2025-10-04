import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/Shared/Shared_screen/add_travil.dart';
import 'package:second_project/Shared/Shared_screen/homepage_screen.dart';
import 'package:second_project/Shared/Shared_screen/map_screen.dart';
import 'package:second_project/Shared/Shared_screen/ticket_screen.dart';
import 'package:second_project/Shared/Shared_screen/profile_screen.dart';
import 'package:second_project/States/navigation_states.dart';

class Navigationcontroller extends Cubit<Navigationstates> {
  Navigationcontroller() : super(NavigationChangeState(0, Homepage()));
  List screens = [
    Homepage(),
    Ticket_screen(),
    Add_trip(),
    Map_screen(),
    Profile_screen()
  ];

  void move(int index) {
    emit(NavigationChangeState(index, screens[index]));
  }
}
