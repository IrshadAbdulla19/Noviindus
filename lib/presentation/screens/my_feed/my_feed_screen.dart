import 'package:flutter/material.dart';
import 'package:machinetest/presentation/widgets/feed_card.dart';

class MyFeedScreen extends StatefulWidget {
  const MyFeedScreen({super.key});

  @override
  State<MyFeedScreen> createState() => _MyFeedScreenState();
}

class _MyFeedScreenState extends State<MyFeedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text('My Feeds'),
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return FeedCardwidget();
        },
        itemCount: 10,
      ),
    );
  }
}
