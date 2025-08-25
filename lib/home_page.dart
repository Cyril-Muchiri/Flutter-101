import 'package:flutter/material.dart';
import 'package:flutter_application_run1/welcome_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (BuildContext context) {
                return WelcomePage();
              },
            ),
          );
        },
        child: Text("Welcome"),
      ),
    );
  }
}
