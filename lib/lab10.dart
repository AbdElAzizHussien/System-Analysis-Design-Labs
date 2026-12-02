import 'package:material_ui/material_ui.dart';


class validation extends StatefulWidget{
  const validation({super.key});
  @override
  State<validation> createState() => _validationState();
}
class _validationState extends State<validation> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  String message = "";


  void submit() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    setState(() {
      if(!email.contains('@')) {
        message = "The email must contain '@'";
      } else if (password.length < 6) {
        message = 'Password is too short';
      }
      else {
        message = "input valid";
      }
    });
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
    body: Center(
      child: Column(
        children: [
          TextField(
            controller: emailController,
            decoration: InputDecoration(
              labelText: "Email"
            ),
          ),
          TextField(
            controller: passwordController,
            decoration: InputDecoration(
                labelText: "password"

            ),
            obscureText: true,
          ),

          ElevatedButton(onPressed: submit, child: Text("Submit")),
          Text(message),
        ],
      ),
    )


    );
  }
}