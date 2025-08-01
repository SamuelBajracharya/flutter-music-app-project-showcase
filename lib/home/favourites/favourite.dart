import "package:flutter/material.dart";

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(2),
                      child: const Icon(
                        Icons.music_note,
                        color: Color(0xFFFF8C42),
                        size: 34,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      "Favourites",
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
              children: [
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFF8C42),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    minimumSize: const Size(175, 50),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.shuffle, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(
                        "Shuffle",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 65, 65, 65),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    minimumSize: const Size(175, 50),
                  ),
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: const BoxDecoration(
                          color: Color(0xFFFF8C42),
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(2),
                        child: const Icon(
                          Icons.play_arrow,
                          color: Color.fromARGB(255, 24, 26, 32),
                          size: 14,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "Play",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "175 Favourites",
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

            FavouriteCard(
              imagePath: "assets/images/DieForYou.png",
              artist: "The Weekend",
              song: "Die For You",
            ),
            const SizedBox(height: 16),

            GestureDetector(
              onTap: () {
                Navigator.of(context).pushNamed("/music");
              },
              child: FavouriteCard(
                imagePath: "assets/images/Starboy.webp",
                artist: "The Weekend, Daft Punk",
                song: "Starboy",
              ),
            ),
            const SizedBox(height: 16),

            FavouriteCard(
              imagePath: "assets/images/Without You.png",
              artist: "Just Lowkey",
              song: "Starboy Speed Up",
            ),
            const SizedBox(height: 16),

            FavouriteCard(
              imagePath: "assets/images/Disaster.png",
              artist: "The Weekend",
              song: "Blinding Lights",
            ),
            const SizedBox(height: 16),

            FavouriteCard(
              imagePath: "assets/images/DieForYou.png",
              artist: "The Weekend",
              song: "Die For You",
            ),
            const SizedBox(height: 16),

            FavouriteCard(
              imagePath: "assets/images/Starboy.webp",
              artist: "The Weekend, Daft Punk",
              song: "Starboy",
            ),
          ],
        ),
      ),
    );
  }
}

class FavouriteCard extends StatefulWidget {
  final String imagePath;
  final String artist;
  final String song;

  const FavouriteCard({
    super.key,
    required this.imagePath,
    required this.artist,
    required this.song,
  });

  @override
  State<FavouriteCard> createState() => _SongsCardState();
}

class _SongsCardState extends State<FavouriteCard> {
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
                widget.song,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.artist,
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
