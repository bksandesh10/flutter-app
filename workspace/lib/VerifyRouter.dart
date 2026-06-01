import 'package:flutter/material.dart';
import 'Mobile/Verification.dart';
import 'Desktop/DeskVerification.dart';
import 'Tablet/TabVerification.dart';

class Verifyrouter extends StatelessWidget {
  const Verifyrouter({super.key});

  @override
  Widget build(BuildContext context) {
    double Width = MediaQuery.of(context).size.width;
    return Width < 768 ? Verification() : Width < 1024 ? Tabverification() : Deskverification();
  }
}
