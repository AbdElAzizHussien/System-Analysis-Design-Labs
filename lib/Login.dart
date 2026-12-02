import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:untitled/Registeration.dart';

class LoginPage extends StatefulWidget {

  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();

}


class _LoginPageState extends State<LoginPage> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool isLoading = false;
  String errorMessage = "";


  Future<void> login() async {

    if (!formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = "";
    });

    try {

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

    }

    on FirebaseAuthException catch (e) {

      setState(() {
        errorMessage = e.message ?? "Login failed";
      });

    }

    catch (e) {

      setState(() {
        errorMessage = "Something went wrong";
      });

    }

    finally {

      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }

    }

  }


  @override
  void dispose() {

    emailController.dispose();
    passwordController.dispose();

    super.dispose();

  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Login"),
        centerTitle: true,
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Form(

          key: formKey,

          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              const Icon(
                Icons.account_circle,
                size: 80,
                color: Colors.blue,
              ),

              const SizedBox(height: 25),

              // EMAIL FIELD

              TextFormField(

                controller: emailController,

                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "Please enter your email";
                  }

                  return null;

                },

              ),

              const SizedBox(height: 15),

              // PASSWORD FIELD

              TextFormField(

                controller: passwordController,

                obscureText: true,

                decoration: const InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "Please enter your password";
                  }

                  return null;

                },

              ),

              const SizedBox(height: 15),

              // ERROR MESSAGE

              Text(
                errorMessage,
                style: const TextStyle(color: Colors.red),
              ),

              const SizedBox(height: 10),

              // LOGIN BUTTON

              SizedBox(

                width: double.infinity,

                child: ElevatedButton(

                  onPressed: isLoading ? null : login,

                  child: isLoading
                      ? const CircularProgressIndicator()
                      : const Text("Login"),

                ),

              ),

              // REGISTER NAVIGATION

              TextButton(

                onPressed: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Registeration(),
                    ),
                  );

                },

                child: const Text("Don't have an account? Register"),

              ),

            ],

          ),

        ),

      ),

    );

  }

}

