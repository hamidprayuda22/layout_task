import 'package:flutter/material.dart';

class HorizontalMovieList extends StatelessWidget {
  const HorizontalMovieList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 4,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          return Container(
            width: 100,
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(14),
              image: DecorationImage(
                image: AssetImage("assets/images/wolverine_deadpool.jpeg"),
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}
