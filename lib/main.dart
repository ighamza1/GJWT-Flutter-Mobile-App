import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/services_screen.dart';
import 'screens/media_screen.dart';
import 'screens/about_screen.dart';
import 'screens/donate_screen.dart';
import 'screens/volunteers_screen.dart';
import 'screens/contact_screen.dart';
import 'screens/admin_login.dart';
import 'screens/admin_dashboard.dart';


void main() {
runApp(const GJWTApp());
}


class GJWTApp extends StatelessWidget {
const GJWTApp({Key? key}) : super(key: key);


@override
Widget build(BuildContext context) {
return MaterialApp(
title: 'Ghulab Jan Welfare Trust',
debugShowCheckedModeBanner: false,
theme: ThemeData(
primarySwatch: Colors.amber,
fontFamily: 'Poppins',
scaffoldBackgroundColor: Colors.white,
),
initialRoute: '/',
routes: {
'/': (ctx) => const HomeScreen(),
'/services': (ctx) => const ServicesScreen(),
'/media': (ctx) => const MediaScreen(),
'/about': (ctx) => const AboutScreen(),
'/donate': (ctx) => const DonateScreen(),
'/volunteers': (ctx) => const VolunteersScreen(),
'/contact': (ctx) => const ContactScreen(),
'/admin-login': (ctx) => const AdminLoginScreen(),
'/admin-dashboard': (ctx) => const AdminDashboardScreen(),
},
);
}
}