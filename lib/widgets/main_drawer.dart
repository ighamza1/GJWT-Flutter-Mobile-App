import 'package:flutter/material.dart';


class MainDrawer extends StatelessWidget {
const MainDrawer({Key? key}) : super(key: key);


@override
Widget build(BuildContext context) {
Widget tile(String title, String route) => ListTile(
title: Text(title),
onTap: () {
Navigator.pop(context);
if (ModalRoute.of(context)?.settings.name != route) {
Navigator.pushReplacementNamed(context, route);
}
},
);
return Drawer(
child: ListView(
padding: EdgeInsets.zero,
children: [
DrawerHeader(
decoration: const BoxDecoration(color: Colors.amber),
child: Row(
children: [
Image.asset('assets/images/1.png', height: 56),
const SizedBox(width: 10),
const Text('GJ Welfare', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))
],
),
),
tile('Home', '/'),
tile('Services', '/services'),
tile('Media', '/media'),
tile('About', '/about'),
tile('Donate', '/donate'),
tile('Volunteers', '/volunteers'),
tile('Contact', '/contact'),
],
),
);
}
}