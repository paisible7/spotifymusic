import '../models/songs.dart';

class MusicService {
  final List<Songs> songs = [
    Songs(title: "son 1", artist: "Artiste A", duration: Duration(seconds: 60)),
    Songs(title: "son 2", artist: "Artiste B", duration: Duration(seconds: 60)),
    Songs(title: "son 3", artist: "Artiste C", duration: Duration(seconds: 60)),
    Songs(title: "son 4", artist: "Artiste D", duration: Duration(seconds: 60)),
  ];

  List<Songs> getAllSongs() {
    return songs;
  }

  void playsong(Songs song) {
    song.play();
  }

  void pausesong(Songs song) {
    song.pause();
  }

  void stopsong(Songs song) {
    song.stop();
  }
}
