import 'package:flutter/material.dart';

import '../models/songs.dart';
import '../services/music_service.dart';

class HomeScreen extends StatelessWidget {
  final MusicService service = MusicService();
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final song = Songs(
      title: "Ma chanson",
      artist: "Moi",
      duration: Duration(seconds: 3),
    );
    return Scaffold(
      appBar: AppBar(
        title: Text("Spotify"),
        backgroundColor: Colors.green,
        toolbarHeight: 100,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(song.title),

            ElevatedButton(
              onPressed: () => service.playsong(song),
              child: Text("play"),
            ),
          ],
        ),
      ),
    );
  }
}
