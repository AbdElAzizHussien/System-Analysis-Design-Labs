import 'package:material_ui/material_ui.dart';

class Playground extends StatelessWidget {
  const Playground({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(title: const Text('Flutter Playground')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
          TextField(
            decoration:
            InputDecoration(
              labelText: "Name",
              hintText: "Enter your name",
              focusColor: Colors.white,
              prefixIcon: Icon(Icons.person),
              border: OutlineInputBorder()
            ),
            style: TextStyle(
              color: Colors.white,),),
              ElevatedButton(
                onPressed: () {
                  print("Button pressed");
                },
                child: Text("Press me")
              )
            ],
          ),
        ),
      ),
    );
  }
}
