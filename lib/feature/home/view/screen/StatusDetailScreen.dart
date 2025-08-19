import 'package:flutter/material.dart';

class StatusDetailScreen extends StatelessWidget {
  final String name;
  final ImageProvider image;

  const StatusDetailScreen({
    super.key,
    required this.name,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: Column(
        children: [
          Text('$name statues'),
          Center(child: Image(image: image)),
        ],
      ),
    );
  }
}
