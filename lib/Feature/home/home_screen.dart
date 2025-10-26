import 'package:flutter/material.dart';
import 'package:my_verify_status/Feature/home/widget/home_screen_cards.dart';
import 'package:my_verify_status/Feature/verify_status/view/verify_status_screen.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = "homeScreen";

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("welcome")),
      body: GridView.count(
        padding: EdgeInsets.all(12),
        crossAxisCount: 2,
        children: [
          HomeScreenCards(
            title: "Verify_Status",
            image: Icons.document_scanner,
            onTap: () {
              Navigator.pushNamed(context, VerifyStatusScreen.routeName);
            },
          ),
        ],
      ),
    );
  }
}
