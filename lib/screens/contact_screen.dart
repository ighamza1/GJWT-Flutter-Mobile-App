import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/main_appbar.dart';
import '../widgets/main_drawer.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({Key? key}) : super(key: key);

  final String facebook = 'https://www.facebook.com/share/14Jt8a2ECy/';
  final String instagram = 'https://www.instagram.com/gulabjanwelfaretrust';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(title: 'Contact'),
      drawer: const MainDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Contact Us', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Email: info@gjwt.org (placeholder)'),
            const SizedBox(height: 4),
            const Text('Phone: 0332-5204299'),
            const SizedBox(height: 12),
            Row(
              children: [
                IconButton(onPressed: () => launchUrl(Uri.parse(facebook)), icon: const Icon(Icons.facebook, color: Colors.blue)),
                IconButton(onPressed: () => launchUrl(Uri.parse(instagram)), icon: const Icon(Icons.camera_alt, color: Colors.pink)),
              ],
            )
          ],
        ),
      ),
    );
  }
}