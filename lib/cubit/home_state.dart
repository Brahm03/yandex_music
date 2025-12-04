import 'package:video_player_app/model/audio_model.dart';

abstract class HomeState {}

class HomeLoadingState extends HomeState {}

class HomeErrorState extends HomeState {
  final String errorText;

  HomeErrorState({required this.errorText});
}

class HomeSuccessState extends HomeState {
  final AudioModel data;
  final bool isPlaying;
  final int currentAudioIndex;

  HomeSuccessState({required this.data, this.isPlaying = false, this.currentAudioIndex = 0});
}
