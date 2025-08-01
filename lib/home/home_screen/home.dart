import 'package:flutter/material.dart';
import 'package:project/components/home_top.dart';
import 'package:project/home/home_screen/albums.dart';
import 'package:project/home/home_screen/artists.dart';
import 'package:project/home/home_screen/folders.dart';
import 'package:project/home/home_screen/songs.dart';
import 'package:project/home/home_screen/suggested.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedTab = 0;
  final List<String> tabs = [
    'Suggested',
    'Songs',
    'Artists',
    'Albums',
    'Folders',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HomeTop(),

          const SizedBox(height: 20),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(tabs.length, (index) {
                final isSelected = selectedTab == index;
                return Padding(
                  padding: const EdgeInsets.only(right: 30),
                  child: GestureDetector(
                    onTap: () => setState(() {
                      selectedTab = index;
                    }),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          tabs[index],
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
                          width: 70,
                          color: isSelected
                              ? const Color(0xFFFF8C42)
                              : Colors.transparent,
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),

          Container(
            width: double.infinity,
            height: 1,
            color: const Color.fromARGB(255, 76, 76, 76),
          ),

          const SizedBox(height: 24),

          Expanded(child: _buildTabContent()),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    switch (selectedTab) {
      case 0:
        return Suggested();
      case 1:
        return Songs();
      case 2:
        return Artists();
      case 3:
        return Albums();
      case 4:
        return Folders();
      default:
        return const SizedBox.shrink();
    }
  }
}
