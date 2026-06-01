import 'package:flutter/material.dart';
import 'Desktop/DeskDashboard.dart';
import 'Tablet/TabDashboard.dart';
import 'Mobile/MDashboard.dart';

class Dashboardrouter extends StatelessWidget {
  const Dashboardrouter({super.key});

  @override
  Widget build(BuildContext context) {
    double Width = MediaQuery.of(context).size.width;
    return  Width < 768 ? Mdashboard() : Width < 1024 ? Tabdashboard(): Deskdashboard();
  }
}
