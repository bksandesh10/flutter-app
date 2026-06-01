import 'package:flutter/material.dart';

class Deskdashboard extends StatefulWidget {
  const Deskdashboard({super.key});

  @override
  State<Deskdashboard> createState() => _DeskdashboardState();
}

class _DeskdashboardState extends State<Deskdashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Text("Dashboard"),
    );
  }
}
