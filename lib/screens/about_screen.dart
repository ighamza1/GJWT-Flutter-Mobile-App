import 'package:flutter/material.dart';
import '../widgets/main_appbar.dart';
import '../widgets/main_drawer.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(title: 'About Us'),
      drawer: const MainDrawer(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              _personCard(
                name: 'Qaisar Khan Tanoli',
                title: 'Senior Journalist | News Anchor | Sportsman',
                image: 'assets/images/founder.jpg',
                paragraphs: const [
                  'Qaisar Khan Tanoli is a Senior Journalist with nearly two decades of experience. He holds a Master\'s degree in Mass Communication.',
                  'He has worked with international platforms like CNN and CBS, bringing authenticity and depth to reporting. He has interviewed Prime Ministers and the President of Pakistan.',
                  'He played for Pakistan U19 cricket team and has won multiple awards. Known for networking, kindness, and approachability.'
                ],
              ),
              const SizedBox(height: 18),
              _personCard(
                name: 'Hamza Khan Tanoli',
                title: 'Web Developer | IT Expert | Sportsman',
                image: 'assets/images/co-founder.jpg',
                paragraphs: const [
                  'Hamza is a Bahria University student and web developer with multiple certificates in software development.',
                  'He is a professional swimmer and cricketer, enjoys horse riding, and co-founded the trust to serve humanity.',
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _personCard({required String name, required String title, required String image, required List<String> paragraphs}) {
    return Card(
      elevation: 4,
      child: Column(
        children: [
          Image.asset(image, width: double.infinity, height: 360, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Text(title, style: TextStyle(color: Colors.grey[700])),
                const SizedBox(height: 8),
                ...paragraphs.map((p) => Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Text(p),
                    )),
              ],
            ),
          )
        ],
      ),
    );
  }
}