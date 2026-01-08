import 'dart:convert'; // Added this import for json decoding

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CalmingAudiosPage extends StatefulWidget {
  const CalmingAudiosPage({super.key});

  @override
  State<CalmingAudiosPage> createState() => _CalmingAudiosPageState();
}

class _CalmingAudiosPageState extends State<CalmingAudiosPage> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  String? _currentlyPlaying;
  bool _isPlaying = false;

  final Map<String, List<Map<String, String>>> _audioCategories = {
    "Nature Sounds": [
      {
        "title": "Forest Ambience",
        "duration": "5:20",
        "image": "assets/audios_thumnails/forest.jpg.avif",
        "path": "audios/nature/light-forest-sounds-18673.mp3"  // Removed 'assets/' prefix
      },
      {
        "title": "Ocean Waves",
        "duration": "11:59",
        "image": "assets/audios_thumnails/ocean.jpg",
        "path": "audios/nature/gentle-ocean-waves-mix-2018-19693.mp3"
      },
      {
        "title": "Mountain Stream",
        "duration": "9:53",
        "image": "assets/audios_thumnails/stream.jpg",
        "path": "audios/nature/nature-ambience-323729.mp3"
      },
    ],
    "Guided Meditations": [
      {
        "title": "Morning Calm",
        "duration": "15:00",
        "image": "assets/audios_thumnails/meditation.jpg",
        "path": "audios/meditation/morning.mp3"
      },
      {
        "title": "Sleep Relaxation",
        "duration": "45:00",
        "image": "assets/audios_thumnails/deepsleep.png",
        "path": "audios/meditation/sleep.mp3"
      },
      {
        "title": "Anxiety Relief",
        "duration": "20:00",
        "image": "assets/audios_thumnails/annxiety.png",
        "path": "audios/meditation/anxiety.mp3"
      },
    ],
    "Instrumental Music": [
      {
        "title": "Piano Melodies",
        "duration": "38:22",
        "image": "assets/audios_thumnails/piano_image.png",
        "path": "audios/music/piano.mp3"
      },
      {
        "title": "Japanese Bamboo Flute",
        "duration": "42:15",
        "image": "assets/audios_thumnails/flutee.png",
        "path": "audios/music/flute.mp3"
      },
      {
        "title": "Tibetan Bowls",
        "duration": "52:10",
        "image": "assets/audios_thumnails/bowlss.png",
        "path": "audios/music/bowls.mp3"
      },
    ],
    "White Noises": [
      {
        "title": "Rainfall",
        "duration": "30:00",
        "image": "assets/audios_thumnails/rainn.png",
        "path": "audios/white_noises/rain.mp3"
      },
      {
        "title": "Fan Sound",
        "duration": "40:00",
        "image": "assets/audios_thumnails/fann.png",
        "path": "audios/white_noises/fan.mp3"
      },
      {
        "title": "Brown Noise",
        "duration": "60:00",
        "image": "assets/audios_thumnails/brownn.png",
        "path": "audios/white_noises/brown.mp3"
      },
    ],
  };

  @override
  void initState() {
    super.initState();
    _setupAudioPlayerListeners();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  void _setupAudioPlayerListeners() {
    _audioPlayer.onPlayerStateChanged.listen((state) {
      setState(() {
        _isPlaying = state == PlayerState.playing;
      });
    });

    _audioPlayer.onPlayerComplete.listen((_) {
      setState(() {
        _isPlaying = false;
      });
    });

    _audioPlayer.setReleaseMode(ReleaseMode.stop);
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  Future<void> _playAudio(String path, String title) async {
    try {
      // First check if asset exists
      final manifestContent = await rootBundle.loadString('AssetManifest.json');
      final manifestMap = json.decode(manifestContent) as Map<String, dynamic>;

      if (!manifestMap.containsKey('assets/$path')) {
        throw Exception('Audio file not found in assets');
      }

      if (_currentlyPlaying == path) {
        if (_isPlaying) {
          await _audioPlayer.pause();
        } else {
          await _audioPlayer.resume();
        }
      } else {
        await _audioPlayer.stop();
        await _audioPlayer.play(AssetSource(path));
        setState(() {
          _currentlyPlaying = path;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error playing audio: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F5F4),
      appBar: AppBar(
        title: const Text('Calming Audios'),
        backgroundColor: const Color(0xFFE8F5F4),
        foregroundColor: const Color(0xFF0F4C4C),
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(24),
            sliver: SliverToBoxAdapter(
              child: Text(
                'Select a Category',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: const Color(0xFF0F4C4C),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          ..._audioCategories.entries.map((category) {
            return SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _CategoryHeader(title: category.key),
                  ...category.value.map((audio) => _AudioTile(
                    title: audio['title']!,
                    duration: audio['duration']!,
                    imagePath: audio['image']!,
                    isPlaying: _currentlyPlaying == audio['path'] && _isPlaying,
                    onTap: () => _playAudio(audio['path']!, audio['title']!),
                  )),
                  const SizedBox(height: 24),
                ]),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _CategoryHeader extends StatelessWidget {
  final String title;

  const _CategoryHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: const Color(0xFF0F4C4C),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _AudioTile extends StatelessWidget {
  final String title;
  final String duration;
  final String imagePath;
  final bool isPlaying;
  final VoidCallback onTap;

  const _AudioTile({
    required this.title,
    required this.duration,
    required this.imagePath,
    required this.isPlaying,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            imagePath,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              color: Colors.grey[200],
              child: const Icon(Icons.music_note),
            ),
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          duration,
          style: TextStyle(
            color: Colors.grey[600],
          ),
        ),
        trailing: IconButton(
          icon: Icon(
            isPlaying ? Icons.pause_circle : Icons.play_circle,
            color: const Color(0xFF0F4C4C),
            size: 36,
          ),
          onPressed: onTap,
        ),
      ),
    );
  }
}