import 'dart:developer';

import 'package:flutter/material.dart';

import '../models/songs.dart';
import '../services/music_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MusicService service = MusicService();
  late List<Songs> songs;

  @override
  void initState() {
    super.initState();
    songs = service.getAllSongs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          songs.add(
            Songs(
              title: "sonnerie",
              artist: "alarme",
              duration: Duration(seconds: 4),
            ),
          );
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        title: Text("Spotify Music"),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: songs.length,
        itemBuilder: (context, index) {
          final song = songs[index];

          return ListTile(
            title: Text(song.title),
            subtitle: Text(song.artist),
            trailing: IconButton(
              onPressed: () => service.playsong(song),
              icon: Icon(Icons.play_arrow),
            ),
          );
        },
        scrollDirection: Axis.vertical,
      ),
    );
  }
}
