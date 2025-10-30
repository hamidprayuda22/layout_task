import 'package:flutter/material.dart';
import '../widgets/now_playing_section.dart';
import '../widgets/section_title.dart';
import '../widgets/horizontal_movie_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.category), label: "Genre"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorite"),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const NowPlayingSection(),
                const SizedBox(height: 10),
                const SectionTitle(title: "Trending"),
                const HorizontalMovieList(),
                const SectionTitle(title: "Popular"),
                const HorizontalMovieList(),
                const SectionTitle(title: "Top Rated"),
                const HorizontalMovieList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
