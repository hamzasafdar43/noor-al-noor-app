import 'package:flutter/material.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("explore Screen")),
      body: const Center(
        child: Text(
          "Explore Screen Content Here",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
