import 'package:flutter/material.dart';
import '../widgets/main_appbar.dart';
import '../widgets/main_drawer.dart';

class VolunteersScreen extends StatelessWidget {
  const VolunteersScreen({Key? key}) : super(key: key);

  final List<Map<String, String>> volunteers = const [
    {'name': 'M Ibrahim', 'img': 'assets/images/vol1.jpg', 'desc': 'Social work graduate and leads food distribution.'},
    {'name': 'M Abdullah Bin Abdul Aziz', 'img': 'assets/images/vol2.jpg', 'desc': 'Logistics and donation collection.'},
    {'name': 'ADAM', 'img': 'assets/images/vol3.jpg', 'desc': 'Educational program coordinator.'},
    {'name': 'Ibrahim Tariq', 'img': 'assets/images/vol4.jpg', 'desc': 'Organizes Iftar drives.'},
    {'name': 'Wajhi ur Rehman', 'img': 'assets/images/vol5.jpg', 'desc': 'Manages digital campaigns.'},
    {'name': 'Tayyeb Hussain', 'img': 'assets/images/vol6.png', 'desc': 'Supports elderly and educational programs.'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(title: 'Volunteers'),
      drawer: const MainDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: volunteers.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: MediaQuery.of(context).size.width > 900 ? 3 : (MediaQuery.of(context).size.width > 600 ? 2 : 1),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (ctx, i) {
            final v = volunteers[i];
            return Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                    child: Image.asset(v['img']!, height: 260, width: double.infinity, fit: BoxFit.cover),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(v['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        Text(v['desc']!, style: TextStyle(color: Colors.grey[700])),
                      ],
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