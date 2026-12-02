import 'package:material_ui/material_ui.dart';

class TextFieldd extends StatefulWidget {
  const TextFieldd ({super.key});

  @override
  State<TextFieldd>  createState() => _TextFielddState();
}

class _TextFielddState extends State<TextFieldd> {

  final TextEditingController  nameController = TextEditingController();

  String name = "";

  void getName() {
    setState(() {
      name = nameController.text.trim();
    });


  }
  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,

        children: [
          TextField(
          controller: nameController,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.black,

          ),
        ),
          ElevatedButton(
              onPressed: getName,
           child: Text("Click me")),

          Text(name)
        ]
      ),
      ),
      ),
    );
  }
}