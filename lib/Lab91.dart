import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'Lab92.dart';

class Lab91 extends StatelessWidget{
   const Lab91({super.key});


 @override

  Widget build(BuildContext context) {

   return Scaffold(

     body:Center(

     child: Column(
       children: [
         Text("This is the first Screen"),
         SizedBox(height: 20),
         ElevatedButton(onPressed: () {
           Navigator.push(
             context,
             MaterialPageRoute(builder: (context) => Lab92(), )
           );
         },
             child: Text("Go to the Second Screen"))
       ],
     )
     )
   );
 }
}