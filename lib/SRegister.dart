import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


import 'SHomepage.dart';
import 'SLogin.dart';
class SRegister extends StatelessWidget {
  SRegister({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final departmentController = TextEditingController();
  final nameController = TextEditingController();

  Future<void> register(BuildContext context) async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );



      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SHomepage()),
      );

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Registration failed: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email",
              ),
            ),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
              ),
            ),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Name",
              ),
            ),
            TextField(
              controller: departmentController,
              decoration: InputDecoration(
                labelText: "Name",
              ),
            ),


            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                register(context);
              },
              child: Text("Register"),
            ),



            TextButton(
              onPressed: () {
                Navigator.push(context,
                MaterialPageRoute(builder: (context) => SLogin()));
              },
              child: Text("Back to Login"),
            ),
          ],
        ),
      ),
    );
  }
}