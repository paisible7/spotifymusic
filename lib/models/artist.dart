import 'package:spotifymusic/models/songs.dart';

class Artist {
  final String name;
  final List<Songs> songs;
  Artist({required this.name, required this.songs});

  void addSong(Songs sonnerie) {
    songs.add(sonnerie);
  }
}
