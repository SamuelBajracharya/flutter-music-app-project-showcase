import 'package:flutter/material.dart';
import 'package:project/authentication/login.dart';
import 'package:project/authentication/signup.dart';
import 'package:project/home/favourites/billboard.dart';
import 'package:project/home/favourites/billboard_song.dart';
import 'package:project/home/get_started.dart';
import 'package:project/home/playlist/playlist_song.dart';
import 'package:project/home_screen.dart';
import 'package:project/music.dart';
import 'package:project/search.dart';
import 'package:project/settings/premium.dart';
import 'package:project/splash_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String getStarted = '/getStarted';
  static const String home = '/home';
  static const String billboard = '/billboard';
  static const String billboardSong = '/billboard-song';
  static const String search = '/search';
  static const String playlist = '/playlist';
  static const String music = '/music';
  static const String premium = '/premium';
  static const String login = '/login';
  static const String signup = '/signup';


  static final Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    getStarted: (context) => const GetStarted(),
    home: (context) => const HomeScreen(),
    billboard: (context) => const Billboard(),
    billboardSong: (context) => const BillboardSong(),
    search: (context) => const Search(),
    playlist: (context) => const PlaylistSong(),
    music: (context) => const Music(),
    premium: (context) => const Premium(),
    login: (context) => const Login(),
    signup: (context) => const SignUp(),
  };
}
