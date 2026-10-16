
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController();
  int _selectedIndex = 0;

  final List<IconData> _icons = [
    Icons.home,
    Icons.star,
    Icons.person,
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _changePage(int index) {
    setState(() {
      _selectedIndex = index;
    });

    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: PageView(
          controller: _pageController,
          onPageChanged: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          children: [
            _buildPage('Page 1'),
            _buildPage(
              'Page 2',
              showSafeAreaText: true,
            ),
            _buildPage('Page 3'),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _changePage,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(_icons[0]),
            label: 'Page 1',
          ),
          BottomNavigationBarItem(
            icon: Icon(_icons[1]),
            label: 'Page 2',
          ),
          BottomNavigationBarItem(
            icon: Icon(_icons[2]),
            label: 'Page 3',
          ),
        ],
      ),
    );
  }

  Widget _buildPage(
    String title, {
    bool showSafeAreaText = false,
  }) {
    return Column(
      children: [
        if (showSafeAreaText)
          const Align(
            alignment: Alignment.topLeft,
            child: Text(
              'Teks di paling atas (SafeArea test)',
              style: TextStyle(fontSize: 12),
            ),
          ),
        Expanded(
          child: Center(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
          ),
        ),
      ],
    );
  }
}