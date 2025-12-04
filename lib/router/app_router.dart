import 'package:flutter/material.dart';
import 'package:video_player_app/screens/main_screen.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case "/main":
        return MaterialPageRoute(builder: (context) => MainScreen());
      default:
        return MaterialPageRoute(
          builder: (context) => Center(child: Text('No such kind of page')),
        );
    }
  }
}
