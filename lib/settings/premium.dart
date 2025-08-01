import "package:flutter/material.dart";
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Premium extends StatelessWidget {
  const Premium({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 24, 26, 32),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(
                    Icons.arrow_back,
                    color: Color.fromARGB(255, 221, 221, 221),
                    size: 34,
                  ),
                ),
                const SizedBox(height: 10),
                Center(
                  child: Text(
                    "Subscribe to Premium",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF8C42),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                Center(
                  child: Column(
                    children: [
                      Text(
                        "Enjoy listening songs with better audio quality,",
                        style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                      Text(
                        "without restrictions and without ads.",
                        style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                PremiumCard(
                  amount: 9.99,
                  color: Color(0xFFFF8C42),
                  month: "month",
                ),
                PremiumCard(
                  amount: 19.99,
                  color: const Color.fromARGB(255, 130, 83, 210),
                  month: "3 months",
                ),
                PremiumCard(
                  amount: 30,
                  color: const Color.fromARGB(255, 244, 110, 135),
                  month: "1 year",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PremiumCard extends StatelessWidget {
  final double amount;
  final Color color;
  final String month;

  const PremiumCard({
    super.key,
    required this.amount,
    required this.color,
    required this.month,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Icon(FontAwesomeIcons.crown, color: Colors.white, size: 40),
          ),
          const SizedBox(height: 16),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "\$$amount",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  "/$month",
                  style: const TextStyle(
                    color: Color.fromARGB(255, 215, 215, 215),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            height: 1,
            color: const Color.fromARGB(255, 255, 255, 255),
          ),
          const SizedBox(height: 12),
          _buildFeature("Listening with better audio quality"),
          _buildFeature("Listening without restrictions and ads"),
          _buildFeature("Unlimited skips and shuffle plays"),
        ],
      ),
    );
  }

  Widget _buildFeature(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.check, color: Colors.white, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Color.fromARGB(255, 235, 235, 235),
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
