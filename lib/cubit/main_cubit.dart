import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player_app/cubit/main_state.dart';

class MainCubit extends Cubit<MainState> {
  MainCubit() : super(MainInitialState(currentIndex: 0));

  void changeIndex(int index) {
    print('eski current ${(state as MainInitialState).currentIndex}');
    emit(MainInitialState(currentIndex: index));
    print('yangi index $index');
  }
}
