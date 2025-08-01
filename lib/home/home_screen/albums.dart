import "package:flutter/material.dart";

class Albums extends StatelessWidget {
  const Albums({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final itemWidth = screenWidth / 2;
    const itemHeight = 330.0;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "68 albums",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: const [
                  Text(
                    "Date Modified",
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

          GridView.count(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            crossAxisCount: 2,
            childAspectRatio: itemWidth / itemHeight,
            children: [
              AlbumsCard(
                imagePath: 'assets/images/Weekend.png',
                artist: 'The Weekend',
                album: "Dawn FM",
                date: 2022,
                songs: 16,
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, '/billboard-song');
                },
                child: AlbumsCard(
                  imagePath: 'assets/images/Ariana.png',
                  artist: 'Ariana Grande',
                  album: "Sweetner",
                  date: 2021,
                  songs: 16,
                ),
              ),
              AlbumsCard(
                imagePath: 'assets/images/Save your tears.png',
                artist: 'Treasure',
                album: "First Impact",
                date: 2021,
                songs: 16,
              ),
              AlbumsCard(
                imagePath: 'assets/images/Starboy.webp',
                artist: 'The Weekend',
                album: "Dawn FM",
                date: 2022,
                songs: 16,
              ),
              AlbumsCard(
                imagePath: 'assets/images/Ariana.png',
                artist: 'Ariana Grande',
                album: "Sweetner",
                date: 2021,
                songs: 16,
              ),
              AlbumsCard(
                imagePath: 'assets/images/Save your tears.png',
                artist: 'Treasure',
                album: "First Impact",
                date: 2021,
                songs: 16,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class AlbumsCard extends StatelessWidget {
  final String imagePath;
  final String artist;
  final int date;
  final int songs;
  final String album;

  const AlbumsCard({
    super.key,
    required this.imagePath,
    required this.artist,
    required this.date,
    required this.songs,
    required this.album,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = screenWidth / 2 - 24;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imagePath,
                width: cardWidth,
                height: cardWidth,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    album,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(Icons.more_vert, color: Colors.white),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              "$artist | $date",
              style: const TextStyle(
                color: Color.fromARGB(255, 148, 148, 148),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              "$songs songs",
              style: const TextStyle(
                color: Color.fromARGB(255, 148, 148, 148),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
