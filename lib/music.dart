import "package:flutter/material.dart";

class Music extends StatelessWidget {
  const Music({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 24, 26, 32),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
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
              const SizedBox(height: 24),
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.asset(
                  "assets/images/Starboy.webp",
                  width: 360,
                  height: 360,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),

              Text(
                "Starboy",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 6),

              Text(
                "The Weekend, Daft Punk",
                style: TextStyle(
                  color: const Color.fromARGB(255, 166, 166, 166),
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                height: 1,
                color: const Color.fromARGB(255, 50, 50, 50),
              ),
              const SizedBox(height: 16),
              StaticProgressBar(),
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "03:35",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  Text(
                    "03:50",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ],
              ),
              Container(
                color: const Color(0xFF181A20),
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: const [
                        Icon(
                          Icons.skip_previous,
                          color: Colors.white,
                          size: 34,
                        ),
                        Icon(Icons.replay_10, color: Colors.white, size: 34),
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.orange,
                          child: Icon(
                            Icons.play_arrow,
                            color: Colors.black,
                            size: 45,
                          ),
                        ),
                        Icon(Icons.forward_10, color: Colors.white, size: 34),
                        Icon(Icons.skip_next, color: Colors.white, size: 34),
                      ],
                    ),
                    const SizedBox(height: 24),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: const [
                        Icon(Icons.speed, color: Colors.white),
                        Icon(Icons.timer, color: Colors.white),
                        Icon(Icons.cast, color: Colors.white),
                        Icon(Icons.more_vert, color: Colors.white),
                      ],
                    ),
                    const SizedBox(height: 16),

                    Column(
                      children: const [
                        Icon(
                          Icons.keyboard_arrow_up,
                          color: Colors.white,
                          size: 20,
                        ),
                        Text(
                          "Lyrics",
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StaticProgressBar extends StatelessWidget {
  const StaticProgressBar({super.key});

  @override
  Widget build(BuildContext context) {
    double progress = 0.75;

    return Container(
      color: const Color(0xFF181A20),

      child: Stack(
        children: [
          Container(
            height: 8,
            decoration: BoxDecoration(
              color: Colors.grey.shade800,
              borderRadius: BorderRadius.circular(4),
            ),
          ),

          FractionallySizedBox(
            widthFactor: progress,
            child: Container(
              height: 8,
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
