import 'package:flutter/material.dart';
import 'package:project/components/navbar.dart';
import 'package:project/home/favourites/favourite.dart';
import 'package:project/home/home_screen/home.dart';
import 'package:project/home/playlist/playlist.dart';
import 'package:project/settings/settings.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Widget> _screens = [
    Home(),
    FavouriteScreen(),
    Playlist(),
    Settings(),
  ];

  void _onTabSelected(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 24, 26, 32),

      extendBody: true,
      body: SafeArea(
        child: IndexedStack(index: selectedIndex, children: _screens),
      ),
      bottomNavigationBar: CustomMusicNavBar(
        selectedIndex: selectedIndex,
        onItemSelected: _onTabSelected,
      ),
    );
  }
}
