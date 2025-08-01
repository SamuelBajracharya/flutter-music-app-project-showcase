import "package:flutter/material.dart";

class HomeTop extends StatelessWidget {
  const HomeTop({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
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
              "Mume",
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
    );
  }
}
