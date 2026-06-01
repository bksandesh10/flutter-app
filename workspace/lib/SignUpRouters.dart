import 'package:flutter/material.dart';
import 'Desktop/DesktopSignTab.dart';
import 'Mobile/MobileSignTab.dart';
import 'Tablet/TabletSignTab.dart';

class Signuprouters extends StatelessWidget {
  const Signuprouters({super.key});

  @override
  Widget build(BuildContext context) {
    double Width = MediaQuery.of(context).size.width;

    return  Width < 768 ? Mobilesigntab() : Width < 1024 ? Tabletsigntab(): Desktopsigntab();
  }
}
