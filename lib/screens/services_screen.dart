import 'package:flutter/material.dart';
import '../widgets/main_appbar.dart';
import '../widgets/main_drawer.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({Key? key}) : super(key: key);

  final List<Map<String, String>> services = const [
    {
      'title': 'Ramzan Iftar Dastarkhawn',
      'img': 'assets/images/c4.jpeg',
      'desc': 'Providing Iftar meals to those in need during Ramadan.'
    },
    {
      'title': 'Ramzan Rashan Boxes',
      'img': 'assets/images/c2.jpg',
      'desc': 'Distributing essential grocery boxes to underprivileged families.'
    },
    {
      'title': 'Clothings for Elder Homes',
      'img': 'assets/images/c3.webp',
      'desc': 'Supplying clothing to elderly homes before Eid.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(title: 'Services'),
      drawer: const MainDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView.builder(
          itemCount: services.length,
          itemBuilder: (ctx, i) {
            final s = services[i];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Image.asset(s['img']!, width: 120, height: 90, fit: BoxFit.cover),
                  Expanded(
                    child: ListTile(
                      title: Text(s['title']!),
                      subtitle: Text(s['desc']!),
                      trailing: TextButton(onPressed: () {}, child: const Text('Read More')),
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}