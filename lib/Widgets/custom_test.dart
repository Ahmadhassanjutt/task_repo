import 'package:flutter/material.dart';

class CustomTextSection extends StatelessWidget {
  final String title;
  final String subtitle;

  const CustomTextSection({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.05),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: screenWidth * 0.07, // responsive font
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: screenWidth * 0.03),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: screenWidth * 0.04,
            ),
          ),

        ],
      ),
    );
  }
}
