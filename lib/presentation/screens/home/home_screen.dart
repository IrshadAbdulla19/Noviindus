import 'package:flutter/material.dart';
import 'package:machinetest/core/app_colors.dart';
import 'package:machinetest/presentation/screens/add_feed/add_feed_screen.dart';
import 'package:machinetest/presentation/screens/my_feed/my_feed_screen.dart';
import 'package:machinetest/presentation/widgets/feed_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: appBarWidget(context)),
            SliverToBoxAdapter(child: categoryWidget()),
            SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                return FeedCardwidget();
              }, childCount: 10),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return AddFeedScreen();
              },
            ),
          );
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget appBarWidget(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello Maria',
                  style: const TextStyle(
                    color: AppColors.primaryDark,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Welcome back to Section',
                  style: TextStyle(
                    color: AppColors.secondarytxtClr,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return MyFeedScreen();
                  },
                ),
              );
            },
            child: CircleAvatar(
              radius: 22,
              backgroundColor: AppColors.primary,
              // backgroundImage: NetworkImage(
              //   "https://plus.unsplash.com/premium_photo-1689568126014-06fea9d5d341?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D",
              // ),
            ),
          ),
        ],
      ),
    );
  }

  Widget categoryWidget() {
    final tabs = ['Explore', 'Trending', 'All Categories', 'Popular'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: tabs.asMap().entries.map((entry) {
          final isFirst = entry.key == 0;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isFirst ? AppColors.primary : AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isFirst ? AppColors.primary : AppColors.border,
                ),
              ),
              child: Row(
                children: [
                  if (isFirst) ...[
                    const Icon(Icons.explore, color: Colors.white, size: 14),
                    const SizedBox(width: 6),
                  ],
                  Text(
                    entry.value,
                    style: TextStyle(
                      color: isFirst ? Colors.white : AppColors.onSurface,
                      fontSize: 13,
                      fontWeight: isFirst ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
