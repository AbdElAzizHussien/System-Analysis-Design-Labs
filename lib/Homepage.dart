import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {

  final User user;

  const HomePage({
    super.key,
    required this.user,
  });


  Future<void> logout() async {

    await FirebaseAuth.instance.signOut();

  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Home"),
        centerTitle: true,

        actions: [

          IconButton(

            onPressed: logout,

            icon: const Icon(Icons.logout),

            tooltip: "Logout",

          ),

        ],

      ),

      body: Center(

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            const Icon(
              Icons.account_circle,
              size: 100,
              color: Colors.blue,
            ),

            const SizedBox(height: 20),

            const Text(
              "Welcome!",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text("Logged in as:"),

            Text(
              user.email ?? "No email available",
              style: const TextStyle(
                fontSize: 18,
                color: Colors.blue,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(

              onPressed: logout,

              icon: const Icon(Icons.logout),

              label: const Text("Logout"),

            ),

          ],

        ),

      ),

    );

  }

}