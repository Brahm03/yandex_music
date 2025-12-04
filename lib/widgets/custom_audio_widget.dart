import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:chewie_audio/chewie_audio.dart';
import 'package:flutter/material.dart';

class CustomAudioWidget extends StatefulWidget {
  const CustomAudioWidget({
    super.key,
    required this.musicName,
    required this.filePahth,
    required AnimationController animationController,
  }) : _animationController = animationController;

  final String musicName;
  final String filePahth;

  final AnimationController _animationController;

  @override
  State<CustomAudioWidget> createState() => _CustomAudioWidgetState();
}

class _CustomAudioWidgetState extends State<CustomAudioWidget> {
  late AudioPlayer _audioPlayer;
  late ChewieAudioController chewieAudioController;
  Source? source; // * audio
  Duration hozirgivaxt = Duration(seconds: 0);
  Duration ummiyVaxt = Duration(seconds: 0);

  List<Map> tasklar = [
    {"name": "Coding", "time": "27 nayabr", "isDone": true},
  ];

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _audioPlayer.setSourceDeviceFile(widget.filePahth).then((v) {
      source = _audioPlayer.source;
    });
    _audioPlayer.getDuration().then((value) {
      ummiyVaxt = value!;
      setState(() {});
    });
    _audioPlayer.onPositionChanged.listen((value) {
      hozirgivaxt = value;
      print('Umumiy voxt $hozirgivaxt');
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      subtitle: Text(widget.musicName),

      leading: IconButton(
        onPressed: () {
          if (widget._animationController.status == AnimationStatus.completed) {
            _audioPlayer.pause();
            widget._animationController.reverse();
          } else {
            _audioPlayer.play(source!);
            widget._animationController.forward();
          }
        },
        icon: AnimatedIcon(
          icon: AnimatedIcons.play_pause,
          progress: widget._animationController,
        ),
      ),
    );
  }
}
