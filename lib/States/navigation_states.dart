import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

abstract class Navigationstates {}

class NavigationChangeState extends Navigationstates {
  int currentIndex;
  Widget selectedScreen;

  NavigationChangeState(this.currentIndex, this.selectedScreen);
}
