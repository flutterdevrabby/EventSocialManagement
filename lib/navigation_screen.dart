import 'package:collegepark50_app/features/create_event/presentation/create_event_screen.dart';
import 'package:collegepark50_app/features/event/presentation/event_screen.dart';
import 'package:collegepark50_app/features/home/presentation/home_screen.dart';
import 'package:collegepark50_app/features/inbox/presentation/inbox_screen.dart';
import 'package:collegepark50_app/features/profile/presentation/profile_screen.dart';
import 'package:flutter/material.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  final List<Widget> widgetList = const [
    HomeScreen(),
    EventScreen(),
    CreateEventScreen(),
    InboxScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
