import 'package:flutter/material.dart';
import 'package:my_verify_status/screens/verify_status/verify_status_screen.dart';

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
          InkWell(
            child: Card(
              color: Color(0xFFE1E1E1),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.document_scanner,
                    size: 52,
                    color: Color(0xFF690AC5),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Verify_Status",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Color(0xFF690AC5),
                    ),
                  ),
                ],
              ),
            ),
            onTap: () {
              Navigator.pushNamed(context, VerifyStatusScreen.routeName);
            },
          ),
        ],
      ),
    );
  }
}
