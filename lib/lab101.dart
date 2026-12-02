import 'package:material_ui/material_ui.dart';


class Forms extends StatefulWidget{
  const Forms({super.key});
  @override
  State<Forms> createState() => _FormsState();
}
class _FormsState extends State<Forms> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmpasswordController = TextEditingController();
  String message = "";


  void submit() {

    final valid = formKey.currentState?.validate() == true;

    setState(() {
      message = valid ? "All fields are valid" :
          "Fix the errors";
    });

  }

  void test () {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Snackbar")),

    );
  }
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmpasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
          child: Column(
            children: [
              Form(
                key: formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  children: [
                    TextFormField(
                      controller: emailController,
                      validator: (value) => value == null || !value.contains('@')
                      ? 'Enter a valid email': null,
                    ),
                    TextFormField(
                      controller: passwordController,
                      validator: (value) => (value ?? '').length < 6
                          ? 'password must atleast be more the 6 characters': null,
                    ),

                    TextFormField(
                      controller: confirmpasswordController,
                      validator: (value) =>  value != passwordController.text
                          ? 'password must match': null,
                    ),


                  ],
                ),
              ),

              ElevatedButton(onPressed: submit, child: Text("Submit")),
              Text(message),
              OutlinedButton(onPressed: test, child: Text("ayhaga"),),
            ],
          ),
        )


    );
  }
}