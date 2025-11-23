import 'dart:async';
import 'package:flutter/material.dart';
import '../widgets/main_appbar.dart';
import '../widgets/main_drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> hero = [
    'assets/images/ch.png',
    'assets/images/ch2.png',
    'assets/images/ch3.png',
  ];

  late final PageController _pageController;
  int _currentIndex = 0;
  Timer? _autoPlayTimer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.95);
    _startAutoPlay();
  }

  void _startAutoPlay() {
    _autoPlayTimer?.cancel();
    _autoPlayTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_pageController.hasClients) {
        int next = (_currentIndex + 1) % hero.length;
        _pageController.animateToPage(
          next,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _autoPlayTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: const MainAppBar(title: 'Ghulab Jan Welfare Trust'),
      drawer: const MainDrawer(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero PageView (replaces carousel_slider)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
              child: SizedBox(
                height: 220,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    PageView.builder(
                      controller: _pageController,
                      itemCount: hero.length,
                      onPageChanged: (index) {
                        setState(() => _currentIndex = index);
                      },
                      itemBuilder: (context, index) {
                        final path = hero[index];
                        return AnimatedBuilder(
                          animation: _pageController,
                          builder: (context, child) {
                            return Container(
                              margin: const EdgeInsets.symmetric(horizontal: 6),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12.0),
                                child: Image.asset(path, fit: BoxFit.cover, width: double.infinity),
                              ),
                            );
                          },
                        );
                      },
                    ),

                    // Dots indicator
                    Positioned(
                      bottom: 8,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(hero.length, (i) {
                          final bool active = i == _currentIndex;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: active ? 14 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: active ? Colors.amber : Colors.white70,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Intro
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 18),
              child: Column(
                children: [
                  Text(
                    'Welcome to Ghulab Jan Welfare Trust',
                    style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '"Uniting for the well-being of all"',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/donate'),
                    child: const Text('Donate Now'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
                  )
                ],
              ),
            ),

            // Services (responsive)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: LayoutBuilder(builder: (ctx, constraints) {
                if (constraints.maxWidth < 700) {
                  return Column(
                    children: [
                      const SizedBox(height: 8),
                      _serviceCardColumn(ctx, 'Ramzan Iftar', 'assets/images/c4.jpeg'),
                      const SizedBox(height: 12),
                      _serviceCardColumn(ctx, 'Ramzan Rashan', 'assets/images/c2.jpg'),
                      const SizedBox(height: 12),
                      _serviceCardColumn(ctx, 'Clothing for Elder Homes', 'assets/images/c3.webp'),
                    ],
                  );
                } else {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _serviceCard(ctx, 'Ramzan Iftar', 'assets/images/c4.jpeg')),
                      const SizedBox(width: 12),
                      Expanded(child: _serviceCard(ctx, 'Ramzan Rashan', 'assets/images/c2.jpg')),
                      const SizedBox(width: 12),
                      Expanded(child: _serviceCard(ctx, 'Clothing for Elder Homes', 'assets/images/c3.webp')),
                    ],
                  );
                }
              }),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _serviceCard(BuildContext ctx, String title, String imgPath) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset(imgPath, height: 140, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Text(title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: TextButton(
              onPressed: () => Navigator.pushNamed(ctx, '/services'),
              child: const Text('Read More'),
            ),
          )
        ],
      ),
    );
  }

  Widget _serviceCardColumn(BuildContext ctx, String title, String imgPath) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: [
          Image.asset(imgPath, height: 180, width: double.infinity, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pushNamed(ctx, '/services'),
                    child: const Text('Read More'),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}