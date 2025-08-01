import "package:flutter/material.dart";
import "package:project/home/home_screen/home.dart";

class CustomTabBar extends StatefulWidget {
  const CustomTabBar({super.key});

  @override
  State<CustomTabBar> createState() => _CustomTabBarState();
}

class _CustomTabBarState extends State<CustomTabBar> {
  int selectedIndex = 0;
  final List<String> tabs = ['Suggested', 'Songs', 'Artists', 'Albums'];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1A1A1A),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: tabs.asMap().entries.map((entry) {
          int index = entry.key;
          String tab = entry.value;
          bool isSelected = index == selectedIndex;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });

              switch (index) {
                case 0:
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Home()),
                  );
                  break;
                case 1:
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(builder: (context) => const SongsPage()),
                  // );
                  break;
                case 2:
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) => const ArtistsPage(),
                  //   ),
                  // );
                  break;
                case 3:
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(builder: (context) => const AlbumsPage()),
                  // );
                  break;
              }
            },
            child: Container(
              margin: const EdgeInsets.only(right: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    tab,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isSelected
                          ? const Color(0xFFFF8C42)
                          : const Color(0xFF666666),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 2,
                    width: tab.length * 8.0,
                    color: isSelected
                        ? const Color(0xFFFF8C42)
                        : Colors.transparent,
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
