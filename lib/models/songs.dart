import 'package:spotifymusic/abstractions/playable.dart';

class Songs implements Playable {
  final String title;
  final String artist;
  final Duration duration;

  Songs({required this.title, required this.artist, required this.duration});

  @override
  void play() {
    print("Lecture de $title");
  }

  @override
  void pause() {
    print("Pause de $title");
  }

  @override
  void stop() {
    print("Arrêt de $title");
  }
}
