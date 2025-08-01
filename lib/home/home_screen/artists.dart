import "package:flutter/material.dart";

class Artists extends StatelessWidget {
  const Artists({super.key});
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
                "85 artists",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: const [
                  Text(
                    "Date Added",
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
          ArtistsCard(
            imagePath: 'assets/images/Ariana.png',
            album: 1,
            artist: 'Ariana Grande',
            songs: 20,
          ),
          const SizedBox(height: 16),
          ArtistsCard(
            imagePath: 'assets/images/Weekend.png',
            album: 1,
            artist: 'The Weekend',
            songs: 16,
          ),
          const SizedBox(height: 16),
          ArtistsCard(
            imagePath: 'assets/images/Acidrap.png',
            album: 2,
            artist: 'Acidrap',
            songs: 28,
          ),
          const SizedBox(height: 16),
          ArtistsCard(
            imagePath: 'assets/images/Ariana.png',
            album: 1,
            artist: 'Ariana Grande',
            songs: 20,
          ),
          const SizedBox(height: 16),
          ArtistsCard(
            imagePath: 'assets/images/Weekend.png',
            album: 1,
            artist: 'The Weekend',
            songs: 16,
          ),
          const SizedBox(height: 16),
          ArtistsCard(
            imagePath: 'assets/images/Acidrap.png',
            album: 2,
            artist: 'Acidrap',
            songs: 28,
          ),
        ],
      ),
    );
  }
}

class ArtistsCard extends StatelessWidget {
  final String imagePath;
  final String artist;
  final int album;
  final int songs;

  const ArtistsCard({
    super.key,
    required this.imagePath,
    required this.artist,
    required this.album,
    required this.songs,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(radius: 40, backgroundImage: AssetImage(imagePath)),
        const SizedBox(width: 14),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                artist,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "$album albums  |  $songs Songs",
                style: const TextStyle(
                  color: Color.fromARGB(255, 148, 148, 148),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
