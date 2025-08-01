import "package:flutter/material.dart";

class Suggested extends StatelessWidget {
  const Suggested({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Recently Played",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              Text(
                "See All",
                style: TextStyle(
                  color: Color(0xFFFF8C42),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                AlbumCard(
                  imagePath: 'assets/images/Shades of Love.png',
                  songName: 'Shades of Love',
                  artistName: 'Ania Szarm..',
                ),
                const SizedBox(width: 17),
                AlbumCard(
                  imagePath: 'assets/images/Without You.png',
                  songName: 'Without You',
                  artistName: 'The Kid LAROI',
                ),
                const SizedBox(width: 17),

                AlbumCard(
                  imagePath: 'assets/images/Save your tears.png',
                  songName: 'Save Your',
                  artistName: 'Tears The We',
                ),
                const SizedBox(width: 17),
                AlbumCard(
                  imagePath: 'assets/images/Shades of Love.png',
                  songName: 'Shades of Love',
                  artistName: 'Ania Szarm..',
                ),
                const SizedBox(width: 17),
                AlbumCard(
                  imagePath: 'assets/images/Without You.png',
                  songName: 'Without You',
                  artistName: 'The Kid LAROI',
                ),
                const SizedBox(width: 17),

                AlbumCard(
                  imagePath: 'assets/images/Save your tears.png',
                  songName: 'Save Your',
                  artistName: 'Tears The We',
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Artists",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              Text(
                "See All",
                style: TextStyle(
                  color: Color(0xFFFF8C42),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ArtistsCard(
                  imagePath: "assets/images/Ariana.png",
                  artistName: "Ariana Grande",
                ),
                const SizedBox(width: 16),
                ArtistsCard(
                  imagePath: "assets/images/Weekend.png",
                  artistName: "The Weeknd",
                ),
                const SizedBox(width: 16),
                ArtistsCard(
                  imagePath: "assets/images/Acidrap.png",
                  artistName: "Acidrap",
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Most Played",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              Text(
                "See All",
                style: TextStyle(
                  color: Color(0xFFFF8C42),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                AlbumCard(
                  imagePath: 'assets/images/Shades of Love.png',
                  songName: 'Shades of Love',
                  artistName: 'Ania Szarm..',
                ),
                const SizedBox(width: 17),
                AlbumCard(
                  imagePath: 'assets/images/Without You.png',
                  songName: 'Without You',
                  artistName: 'The Kid LAROI',
                ),
                const SizedBox(width: 17),

                AlbumCard(
                  imagePath: 'assets/images/Save your tears.png',
                  songName: 'Save Your',
                  artistName: 'Tears The We',
                ),
                const SizedBox(width: 17),
                AlbumCard(
                  imagePath: 'assets/images/Shades of Love.png',
                  songName: 'Shades of Love',
                  artistName: 'Ania Szarm..',
                ),
                const SizedBox(width: 17),
                AlbumCard(
                  imagePath: 'assets/images/Without You.png',
                  songName: 'Without You',
                  artistName: 'The Kid LAROI',
                ),
                const SizedBox(width: 17),

                AlbumCard(
                  imagePath: 'assets/images/Save your tears.png',
                  songName: 'Save Your',
                  artistName: 'Tears The We',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AlbumCard extends StatelessWidget {
  final String imagePath;
  final String songName;
  final String artistName;

  const AlbumCard({
    super.key,
    required this.imagePath,
    required this.songName,
    required this.artistName,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            imagePath,
            width: 120,
            height: 120,
            fit: BoxFit.cover,
          ),
        ),

        const SizedBox(height: 8),

        SizedBox(
          width: 100,
          child: Text(
            songName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontFamily: "Poppins",
            ),
          ),
        ),

        SizedBox(
          width: 100,
          child: Text(
            artistName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              color: Color.fromARGB(255, 255, 255, 255),
              fontWeight: FontWeight.w600,
              fontFamily: "Poppins",
            ),
          ),
        ),
      ],
    );
  }
}

class ArtistsCard extends StatelessWidget {
  final String imagePath;
  final String artistName;
  const ArtistsCard({
    super.key,
    required this.imagePath,
    required this.artistName,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(radius: 60, backgroundImage: AssetImage(imagePath)),
        const SizedBox(height: 8),
        SizedBox(
          width: 80,
          child: Text(
            artistName,
            textAlign: TextAlign.center,

            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w500,
              fontFamily: "Poppins",
            ),
          ),
        ),
      ],
    );
  }
}
