import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';


class fbtest extends StatelessWidget {
  const fbtest({super.key});


  @override
  Widget build(BuildContext) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Firebase Test"),
        ),
        body: const Center(
          child: Text("Firebase Connected"),
        ),
      ),
    );
  }
}