import 'package:flutter/material.dart';
import 'SignUpRouters.dart';
import 'LoginRouter.dart';
import 'VerifyRouter.dart';
import 'DashboardRouter.dart';
void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const Signuprouters(),
        '/login':(context) => const Loginrouter(),
        '/verify':(context) => const Verifyrouter(),
        '/dashboard' : (context) => const Dashboardrouter()
      },

    );
  }
}



