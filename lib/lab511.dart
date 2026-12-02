import 'package:material_ui/material_ui.dart';


class studentss extends StatelessWidget {
  const studentss ({super.key});


  @override

  Widget build(BuildContext context) {

    return Scaffold(
      body:
      Center(
        child: TextField(
          style: TextStyle(
            fontSize: 24,
            color: Colors.black,
          ) ,
          decoration: const InputDecoration(
            labelText: "Enter your name",
            prefixIcon: Icon(Icons.person),
              suffixIcon: Icon(Icons.home),

          ),
        ),
      ),
    );
  }


}