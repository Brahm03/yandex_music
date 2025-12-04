import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player_app/cubit/main_cubit.dart';
import 'package:video_player_app/cubit/main_state.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainCubit, MainState>(
      builder: (context, state) {
        return Scaffold(
          body: (state as MainInitialState).pages[state.currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            onTap: (value) {
              context.read<MainCubit>().changeIndex(value);
            },
            currentIndex: (state as MainInitialState).currentIndex,
            items: [
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.settings),
                label: 'Settings',
              ),
            ],
          ),
        );
      },
    );
  }
}
