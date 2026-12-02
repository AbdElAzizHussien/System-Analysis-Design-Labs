import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:untitled/SLogin.dart';
import 'package:material_ui/material_ui.dart';

class SHomepage extends StatelessWidget {
  SHomepage({super.key});

  final user = FirebaseAuth.instance.currentUser;

  Future<void> logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => SLogin()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text("Welcome!"),

            SizedBox(height: 10),

            Text(
              "Email: ${user?.email}",
              style: TextStyle(fontSize: 18),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                logout(context);
              },
              child: Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}