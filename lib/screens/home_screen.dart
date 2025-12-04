import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player_app/cubit/home_cubit.dart';
import 'package:video_player_app/cubit/home_state.dart';
import 'package:video_player_app/main.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeLoadingState) {
          return Center(child: CircularProgressIndicator());
        } else if (state is HomeErrorState) {
          return Center(child: Text(state.errorText));
        } else if (state is HomeSuccessState) {
          return Scaffold(
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            floatingActionButton: Visibility(
              visible: state.isPlaying,
              child: Card(
                child: ListTile(
                  trailing: IconButton(
                    onPressed: () {
                      audioHandler.pause();
                    },
                    icon: Icon(Icons.pause),
                  ),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      state.data.audios[state.currentAudioIndex].artUri,
                      height: 60,
                      width: 60,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(state.data.audios[state.currentAudioIndex].title),
                  subtitle: Text(
                    state.data.audios[state.currentAudioIndex].artist,
                  ),
                ),
              ),
            ),
            appBar: AppBar(
              automaticallyImplyLeading: false,
              title: Text('Yandex Music'),
            ),

            body: ListView.builder(
              itemCount: state.data.audios.length,
              itemBuilder: (context, index) {
                return Card(
                  child: InkWell(
                    onTap: () {
                      context.read<HomeCubit>().playMusic(
                        state.data.audios[index],
                        index,
                      );
                    },
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.network(
                          state.data.audios[index].artUri,
                          height: 60,
                          width: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(state.data.audios[index].title),
                      subtitle: Text(state.data.audios[index].artist),
                    ),
                  ),
                );
              },
            ),
          );
        } else {
          return SizedBox();
        }
      },
    );
  }
}
