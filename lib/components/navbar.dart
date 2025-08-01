import 'package:flutter/material.dart';

class CustomMusicNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const CustomMusicNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  final List<IconData> icons = const [
    Icons.home,
    Icons.favorite,
    Icons.queue_music,
    Icons.settings,
  ];

  final List<String> labels = const [
    'Home',
    'Favorites',
    'Playlists',
    'Settings',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 4, right: 4, bottom: 20, top: 4),
      height: 90,

      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 24, 26, 32),

        boxShadow: [
          BoxShadow(color: Color.fromARGB(31, 200, 200, 200), blurRadius: 6),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(4, (index) {
          final isSelected = index == selectedIndex;

          return GestureDetector(
            onTap: () => onItemSelected(index),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icons[index],
                  color: isSelected
                      ? const Color(0xFFFF8C42)
                      : Colors.grey[400],
                  size: 28,
                ),
                const SizedBox(height: 6),
                Text(
                  labels[index],
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                    fontFamily: "Poppins",
                    color: isSelected
                        ? const Color(0xFFFF8C42)
                        : Colors.grey[400],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
