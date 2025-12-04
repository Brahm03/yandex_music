import 'package:flutter/cupertino.dart';
import 'package:video_player_app/screens/home_screen.dart';
import 'package:video_player_app/screens/settings_screen.dart';

abstract class MainState {}

class MainInitialState extends MainState {
  int currentIndex;

  List<Widget> pages = [HomeScreen(), SettingsScreen()];

  MainInitialState({required this.currentIndex});
}
