import 'package:flutter/material.dart';

import 'crew_tracker_screen.dart';
import 'snap_feed_screen.dart';

/// 하단 탭으로 두 핵심 화면을 전환하는 루트 화면.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  final List<Widget> _screens = const [
    CrewTrackerScreen(),
    SnapFeedScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.map_rounded),
            label: '크루 트래커',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.photo_camera_back_rounded),
            label: '라이더 스냅',
          ),
        ],
      ),
    );
  }
}
