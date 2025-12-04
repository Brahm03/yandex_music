class AudioModel {
  List<Audio> audios;

  AudioModel({required this.audios});

  factory AudioModel.fromJson(Map<String, dynamic> json) => AudioModel(
    audios: List<Audio>.from(json["audios"].map((x) => Audio.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "audios": List<dynamic>.from(audios.map((x) => x.toJson())),
  };
}

class Audio {
  String link;
  String title;
  String album;
  String artist;
  int duration;
  String artUri;

  Audio({
    required this.link,
    required this.title,
    required this.album,
    required this.artist,
    required this.duration,
    required this.artUri,
  });

  factory Audio.fromJson(Map<String, dynamic> json) => Audio(
    link: json["link"] ?? "",
    title: json["title"] ?? "",
    album: json["album"] ?? "",
    artist: json["artist"] ?? "",
    duration: json["duration"] ?? 0,
    artUri: json["artUri"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "link": link,
    "title": title,
    "album": album,
    "artist": artist,
    "duration": duration,
    "artUri": artUri,
  };
}
