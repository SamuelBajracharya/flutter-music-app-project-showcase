import "package:flutter/material.dart";

class Folders extends StatelessWidget {
  const Folders({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "40 folders",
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

          // Divider
          Container(
            width: double.infinity,
            height: 1,
            color: const Color.fromARGB(255, 50, 50, 50),
          ),
          const SizedBox(height: 20),

          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, "/billboard");
            },
            child: FoldersCard(title: "Top 100 Billboards", songs: 100),
          ),
          const SizedBox(height: 16),
          FoldersCard(title: "My Favourite Songs", songs: 240),
          const SizedBox(height: 16),
          FoldersCard(title: "Ariana Grande", songs: 44),
          const SizedBox(height: 16),
          FoldersCard(title: "Most Popular Songs", songs: 120),
          const SizedBox(height: 16),
          FoldersCard(title: "Childhood Memories", songs: 55),
          const SizedBox(height: 16),
          FoldersCard(title: "Great Soundtracks", songs: 100),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class FoldersCard extends StatelessWidget {
  final String title;
  final int songs;

  const FoldersCard({super.key, required this.title, required this.songs});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.folder, color: Color(0xFFFF8C42), size: 100),
        const SizedBox(width: 14),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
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
        const Icon(Icons.more_vert, color: Colors.white),
      ],
    );
  }
}
