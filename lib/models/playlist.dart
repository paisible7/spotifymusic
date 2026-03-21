import 'package:spotifymusic/models/songs.dart';

class Playlist {
  final String name;
  final List<Songs> songs;
  Playlist({required this.name, required this.songs});
  void addSong(Songs song) {
    songs.add(song);
  }

  void removeSong(Songs song) {
    songs.remove(song);
  }
}
