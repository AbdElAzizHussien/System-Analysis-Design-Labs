import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

import 'Lab91.dart';


class Lab92 extends StatelessWidget{
  const Lab92({super.key});
  @override

  Widget build(BuildContext context) {

    return Scaffold(
        body:Center(
            child: Column(
          children: [
            Text("This is the Second Screen"),

            SizedBox(height: 20),



            ElevatedButton(onPressed: () {
              Navigator.pop(context);
            },
                child: Text("Go to the First Screen")),

          ElevatedButton(onPressed: () {
            Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => Lab91()));

          },
            child: Text("Ayahga")
          ),
          ],
        ),
        ),
    );
  }
}