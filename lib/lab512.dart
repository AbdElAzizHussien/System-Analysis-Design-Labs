import 'package:material_ui/material_ui.dart';

class getStudent extends StatefulWidget{
  const getStudent ({super.key});


  @override
  State<getStudent> createState() => _getStudentState();
}

class _getStudentState extends State<getStudent> {

  final TextEditingController nameController = TextEditingController();
  String name = "";
  void getName () {
     name = nameController.text.trim();

    setState(() {
      Text(name);
    });
  }
  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }
    @override
    Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:Column(
          children: [
            TextField(
            controller: nameController,
          ),
            ElevatedButton(onPressed: getName, child: Text('press me')),
            Text(name),



          ],


      ),



      ),
    );
    }








}