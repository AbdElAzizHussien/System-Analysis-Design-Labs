import 'package:firebase_auth/firebase_auth.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

class Registeration extends StatefulWidget

{
  
  const Registeration({super.key});
  
  @override 
  State<Registeration> createState() => _RegisterationState();
  
}

class _RegisterationState extends State<Registeration> {
  
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  
  
  final formKey = GlobalKey<FormState>();
  
  bool isLoading = false;
  String errorMessage = "";
  
  Future<void> register() async {
    if (!formKey.currentState!.validate()) {
      return;
    }
    setState(() {
      isLoading = true;
      errorMessage = "";
    });
    
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
      );
      if (mounted) {
        Navigator.pop(context);

      }

    }

    on FirebaseAuthException catch (e) {
      setState(() {
        errorMessage = e.message ?? "Registeration failed";

      });
    }

    catch (e) {
      setState(() {
        errorMessage = "Something went wrong";
      });
    }

    finally {
      if(mounted) {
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
        title: const Text("Register"),
        centerTitle: true,
      ),

      body: Padding(padding: const EdgeInsets.all(20),
      child: Form(
        key: formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.person_add,
              size: 80,
              color: Colors.green,


            ),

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

                if (value == null || value.length < 6) {
                  return "Password must be at least 6 characters";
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

            // REGISTER BUTTON

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: isLoading ? null : register,

                child: isLoading
                    ? const CircularProgressIndicator()
                    : const Text("Create Account"),

              ),

            ),

            TextButton(

              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text("Already have an account? Login"),

            ),
          ],
        ),
      ),)
    );
  }
}