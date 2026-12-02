import 'package:material_ui/material_ui.dart';


class Parent extends StatefulWidget{
  const Parent({super.key});

  @override
  State<Parent> createState() => _ParentState();

}

class _ParentState extends State<Parent> {
  int count = 0;

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Center(child: Label(count: count)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => count++),
        child: const Icon(Icons.add),),

    );
  }
}


class Label extends StatelessWidget {
  final int count;
  const Label({super.key, required this.count});

  @override
  Widget build(BuildContext context) => Text('Count: $count');
}