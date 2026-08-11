import 'package:flutter/material.dart';

void main() {
  runApp(const LeoStoryApp());
}

class LeoStoryApp extends StatelessWidget {
  const LeoStoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Leo The Brave Fox',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
          primary: Colors.orange.shade800,
          secondary: Colors.green.shade600,
        ),
        fontFamily: 'Comic Sans MS', // Fallback for playful font
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const StoryScreen(),
      },
    );
  }
}

class StoryScreen extends StatefulWidget {
  const StoryScreen({super.key});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<StoryPage> _pages = [
    StoryPage(
      text: "Wake up, little champions!\nBrave fox Leo starts an amazing secret adventure in the whispering woods...",
      icon: Icons.forest,
      color: Colors.green.shade100,
    ),
    StoryPage(
      text: "The sun was just peaking over the hills. Leo packed his favorite snacks: berries and crunchy nuts.",
      icon: Icons.wb_sunny,
      color: Colors.orange.shade100,
    ),
    StoryPage(
      text: "Suddenly, a friendly owl named Ollie swooped down to guide him to the hidden waterfall.",
      icon: Icons.visibility, // Close enough to an owl eye
      color: Colors.blue.shade100,
    ),
    StoryPage(
      text: "Together they discovered a magical glowing stone that made the whole forest sparkle. The End!",
      icon: Icons.auto_awesome,
      color: Colors.purple.shade100,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemCount: _pages.length,
            itemBuilder: (context, index) {
              final page = _pages[index];
              return Container(
                color: page.color,
                child: SafeArea(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            page.icon,
                            size: 120,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          const SizedBox(height: 48),
                          Text(
                            page.text,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              height: 1.4,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _currentPage > 0
                    ? FloatingActionButton(
                        heroTag: 'prev',
                        onPressed: _previousPage,
                        child: const Icon(Icons.arrow_back),
                      )
                    : const SizedBox(width: 56), // Placeholder to keep spacing
                Row(
                  children: List.generate(
                    _pages.length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _currentPage == index
                            ? Theme.of(context).colorScheme.primary
                            : Colors.black26,
                      ),
                    ),
                  ),
                ),
                _currentPage < _pages.length - 1
                    ? FloatingActionButton(
                        heroTag: 'next',
                        onPressed: _nextPage,
                        child: const Icon(Icons.arrow_forward),
                      )
                    : const SizedBox(width: 56),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class StoryPage {
  final String text;
  final IconData icon;
  final Color color;

  StoryPage({
    required this.text,
    required this.icon,
    required this.color,
  });
}
