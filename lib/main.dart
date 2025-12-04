import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player_app/cubit/home_cubit.dart';
import 'package:video_player_app/cubit/main_cubit.dart';
import 'package:video_player_app/router/app_router.dart';

late AudioHandler audioHandler; // * global -> local

Future<void> main() async {
  
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => MainCubit()),
        BlocProvider(create: (context) => HomeCubit()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          primary: Colors.yellow
        )
      ),
      title: 'Yandex music',
      initialRoute: "/main",
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
