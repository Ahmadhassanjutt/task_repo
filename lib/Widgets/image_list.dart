import 'package:flutter/material.dart';

class HorizontalImageList extends StatelessWidget {
  final int itemCount;
  final String imageUrl;

  const HorizontalImageList({
    super.key,
    required this.itemCount,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final itemWidth = screenWidth * 0.8;   // 35% of screen
    final itemHeight = screenWidth * 0.8;  // proportional height

    return SizedBox(
      height: itemHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: itemCount,
        itemBuilder: (context, index) {
          return Container(
            width: itemWidth,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              image: DecorationImage(
                image: NetworkImage("$imageUrl?random=$index"),
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}



