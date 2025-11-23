import 'package:flutter/material.dart';


class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
final String title;
const MainAppBar({Key? key, this.title = 'GJ Welfare Trust'}) : super(key: key);


@override
Widget build(BuildContext context) {
return AppBar(
title: Row(
children: [
// Ensure the logo exists at assets/images/logo.png
Image.asset('assets/images/1.png', height: 36),
const SizedBox(width: 10),
Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
],
),
centerTitle: false,
actions: [
IconButton(
icon: const Icon(Icons.login),
tooltip: 'Admin',
onPressed: () => Navigator.pushNamed(context, '/admin-login'),
)
],
);
}


@override
Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}