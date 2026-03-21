import '../models/songs.dart';

class MusicService {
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
