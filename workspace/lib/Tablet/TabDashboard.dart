import 'package:flutter/material.dart';

class Tabdashboard extends StatefulWidget {
  const Tabdashboard({super.key});

  @override
  State<Tabdashboard> createState() => _TabdashboardState();
}

class _TabdashboardState extends State<Tabdashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Text("Dashboard"),
    );
  }
}
