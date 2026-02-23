import 'package:flutter/material.dart';
import '../Widgets/custom_test.dart';
import '../Widgets/image_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(100),
          ),
        ),
        backgroundColor: Colors.deepPurpleAccent,
        centerTitle: true,
        title: const Text(
          "Home",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: const [
            HorizontalImageList(
              itemCount: 10,
              imageUrl: "https://picsum.photos/200",
            ),
            CustomTextSection(
              title: "Welcome Ahmad",
              subtitle: "Welcome to our app!",
            ),
            HorizontalImageList(
              itemCount: 10,
              imageUrl: "https://picsum.photos/300",
            ),
          ],
        ),
      ),
    );
  }
}
