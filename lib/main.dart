import 'package:flutter/material.dart';
import 'package:my_verify_status/Feature/home/home_screen.dart';
import 'package:my_verify_status/Feature/verify_status/cubit/verify_status_cubit.dart';
import 'package:my_verify_status/Feature/verify_status/view/verify_status_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "My own feature",
      routes: {
        HomeScreen.routeName: (_) => HomeScreen(),
        VerifyStatusScreen.routeName: (_) =>
            VerifyStatusScreen(),
      },
      initialRoute: HomeScreen.routeName,
    );
  }
}
