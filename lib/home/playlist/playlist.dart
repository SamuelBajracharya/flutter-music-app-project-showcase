import "package:flutter/material.dart";

class Playlist extends StatelessWidget {
  const Playlist({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.arrow_back,
                      color: Color.fromARGB(255, 221, 221, 221),
                      size: 34,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Playlists",
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontFamily: "Poppins",
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/search');
                },
                icon: Icon(Icons.search, color: Colors.white, size: 34),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "14 Playlists",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: const [
                  Text(
                    "Recently Added",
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
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFFF8C42),
                        ),
                        child: const Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 40,
                        ),
                      ),
                      const SizedBox(width: 14),

                      Text(
                        "Add New Playlist",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/playlist');
                    },
                    child: PlaylistCard(
                      imagePath: "assets/images/Favourite.png",
                      name: "My Favourite songs",
                      songs: 345,
                    ),
                  ),
                  const SizedBox(height: 16),
                  PlaylistCard(
                    imagePath: "assets/images/Without You.png",
                    name: "90s Old Songs",
                    songs: 127,
                  ),
                  const SizedBox(height: 16),
                  PlaylistCard(
                    imagePath: "assets/images/Shades of Love.png",
                    name: "Legend Rock Song",
                    songs: 98,
                  ),
                  const SizedBox(height: 16),
                  PlaylistCard(
                    imagePath: "assets/images/Pain.png",
                    name: "Pain - Ryan Janes",
                    songs: 24,
                  ),
                  const SizedBox(height: 16),
                  PlaylistCard(
                    imagePath: "assets/images/Handsome.png",
                    name: "90s Old Songs",
                    songs: 127,
                  ),
                  const SizedBox(height: 16),
                  PlaylistCard(
                    imagePath: "assets/images/Disaster.png",
                    name: "Legend Rock Song",
                    songs: 98,
                  ),
                  const SizedBox(height: 16),
                  PlaylistCard(
                    imagePath: "assets/images/DieForYou.png",
                    name: "Pain - Ryan Janes",
                    songs: 24,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PlaylistCard extends StatelessWidget {
  final String imagePath;
  final String name;
  final int songs;

  const PlaylistCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.songs,
  });
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            imagePath,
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
                name,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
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
        const SizedBox(width: 3),
        const Icon(Icons.more_vert, color: Colors.white),
      ],
    );
  }
}
