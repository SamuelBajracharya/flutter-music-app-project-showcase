import 'package:flutter/material.dart';

class Songs extends StatelessWidget {
  const Songs({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "560 Songs",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: const [
                  Text(
                    "Ascending",
                    style: TextStyle(color: Color(0xFFFF8C42), fontSize: 16),
                  ),
                  SizedBox(width: 6),
                  Icon(Icons.swap_vert, color: Color(0xFFFF8C42), size: 24),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            height: 1,
            color: const Color.fromARGB(255, 50, 50, 50),
          ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/music');
            },
            child: SongsCard(
              imagePath: 'assets/images/Starboy.webp',
              album: 'Starboy',
              artist: 'The Weekend',
              duration: '03:50',
            ),
          ),
          const SizedBox(height: 16),
          SongsCard(
            imagePath: 'assets/images/Disaster.png',
            album: 'Disaster',
            artist: 'Conan Gray',
            duration: '03:58',
          ),
          const SizedBox(height: 16),
          SongsCard(
            imagePath: 'assets/images/Handsome.png',
            album: 'Handsome',
            artist: 'Warren Hue',
            duration: '04:45',
          ),
          const SizedBox(height: 16),

          SongsCard(
            imagePath: 'assets/images/Starboy.webp',
            album: 'Starboy',
            artist: 'The Weekend',
            duration: '03:50',
          ),
          const SizedBox(height: 16),
          SongsCard(
            imagePath: 'assets/images/Disaster.png',
            album: 'Disaster',
            artist: 'Conan Gray',
            duration: '03:58',
          ),
          const SizedBox(height: 16),
          SongsCard(
            imagePath: 'assets/images/Handsome.png',
            album: 'Handsome',
            artist: 'Warren Hue',
            duration: '04:45',
          ),
        ],
      ),
    );
  }
}

class SongsCard extends StatefulWidget {
  final String imagePath;
  final String artist;
  final String album;
  final String duration;

  const SongsCard({
    super.key,
    required this.imagePath,
    required this.artist,
    required this.album,
    required this.duration,
  });

  @override
  State<SongsCard> createState() => _SongsCardState();
}

class _SongsCardState extends State<SongsCard> {
  bool isPlaying = false;

  void togglePlay() {
    setState(() {
      isPlaying = !isPlaying;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            widget.imagePath,
            width: 80,
            height: 80,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 14),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.album,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "${widget.artist}  |  ${widget.duration} mins",
                style: const TextStyle(
                  color: Color.fromARGB(255, 148, 148, 148),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        GestureDetector(
          onTap: togglePlay,
          child: isPlaying
              ? Center(
                  child: Transform.translate(
                    offset: const Offset(-4, 0),
                    child: Icon(
                      Icons.pause,
                      size: 36,
                      color: const Color(0xFFFF8C42),
                    ),
                  ),
                )
              : Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF8C42),
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(4),
                  child: const Icon(
                    Icons.play_arrow,
                    color: Color.fromARGB(255, 24, 26, 32),
                    size: 20,
                  ),
                ),
        ),

        const SizedBox(width: 3),
        const Icon(Icons.more_vert, color: Colors.white),
      ],
    );
  }
}
