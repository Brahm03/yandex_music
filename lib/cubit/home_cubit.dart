import 'dart:convert';

import 'package:audio_service/audio_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player_app/cubit/home_state.dart';
import 'package:video_player_app/gen/assets.gen.dart';
import 'package:video_player_app/main.dart';
import 'package:video_player_app/model/audio_model.dart';
import 'package:video_player_app/service/custom_audio_service.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeLoadingState()) {
    getMusic();
  } // * cunstructor eng birinch

  Future<void> playMusic(Audio audioModel, int index) async {
    try {
      if ((state as HomeSuccessState).isPlaying == true) {
        await AudioService.init(
          builder: () => AudioPlayerHandler(audioModel: audioModel),
        );
        await audioHandler.updateMediaItem(
          MediaItem(
            id: audioModel.link,
            title: audioModel.title,
            album: audioModel.album,
            artist: audioModel.artist,
            artUri: Uri.parse(audioModel.artUri),
            duration: Duration(milliseconds: audioModel.duration),
          ),
        );
        await audioHandler.stop();
        await audioHandler.play();
      } else {
        audioHandler = await AudioService.init(
          builder: () => AudioPlayerHandler(audioModel: audioModel),
          config: const AudioServiceConfig(
            androidNotificationChannelId: 'com.ryanheise.myapp.channel.audio',
            androidNotificationChannelName: 'Audio playback',
            androidNotificationOngoing: true,
          ),
        );
      }
      audioHandler.play();

      emit(
        HomeSuccessState(
          currentAudioIndex: index,
          data: (state as HomeSuccessState).data,
          isPlaying: true,
        ),
      );
    } catch (e) {
      print('xatolik $e');
    }
  }

  Future<void> getMusic() async {
    await Future.delayed(Duration(seconds: 2));
    try {
      final result = await rootBundle.loadString(Assets.mock.audioMock);
      final Map<String, dynamic> temp = json.decode(result);
      final AudioModel data = AudioModel.fromJson(temp);
      emit(HomeSuccessState(data: data));
    } catch (e) {
      emit(HomeErrorState(errorText: 'Tizimda xatolik'));
    }
  }
}
