import 'package:flutter/material.dart';
import 'Desktop/DesktopLogin.dart';
import 'Tablet/TabletLogin.dart';
import 'Mobile/MobileLoginTab.dart';

class Loginrouter extends StatelessWidget {
  const Loginrouter({super.key});

  @override
  Widget build(BuildContext context) {
    double Width = MediaQuery.of(context).size.width;

    return  Width < 768 ? Mobilelogintab() : Width < 1024 ? Tabletlogin(): Desktoplogin();
  }
}
