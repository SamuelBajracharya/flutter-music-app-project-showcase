import "package:flutter/material.dart";

class Billboard extends StatelessWidget {
  const Billboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 24, 26, 32),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.arrow_back,
                      color: Color.fromARGB(255, 221, 221, 221),
                      size: 34,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/search');
                        },
                        icon: Icon(Icons.search, color: Colors.white, size: 34),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color.fromARGB(255, 255, 255, 255),
                            width: 1,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.more_horiz,
                          color: Color.fromARGB(255, 255, 255, 255),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.folder, size: 280, color: Color(0xFFFF8C42)),
                  Text(
                    "Top 100 Billboards",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "100 Songs  |  04:48:25 mins",
                    style: const TextStyle(
                      color: Color.fromARGB(255, 148, 148, 148),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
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
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            65,
                            65,
                            65,
                          ),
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
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                height: 1,
                color: const Color.fromARGB(255, 50, 50, 50),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Songs",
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
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      BillboardCard(
                        imagePath: "assets/images/Pain.png",
                        artist: "Ryan Jones",
                        song: "Pain",
                      ),
                      const SizedBox(height: 16),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/billboard-song');
                        },
                        child: BillboardCard(
                          imagePath: "assets/images/Ariana.png",
                          artist: "Ariana Grande",
                          song: "Dangerous Woman",
                        ),
                      ),
                      const SizedBox(height: 16),

                      BillboardCard(
                        imagePath: "assets/images/Acidrap.png",
                        artist: "Ryan Jones",
                        song: "Chain Smooker",
                      ),
                      const SizedBox(height: 16),

                      BillboardCard(
                        imagePath: "assets/images/Pain.png",
                        artist: "Ryan Jones",
                        song: "Pain",
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BillboardCard extends StatefulWidget {
  final String imagePath;
  final String artist;
  final String song;

  const BillboardCard({
    super.key,
    required this.imagePath,
    required this.artist,
    required this.song,
  });

  @override
  State<BillboardCard> createState() => _SongsCardState();
}

class _SongsCardState extends State<BillboardCard> {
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
                "${widget.artist} ",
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
