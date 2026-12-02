import 'package:material_ui/material_ui.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});


  @override
  State<CounterPage> createState() => _CounterPageState();


}

class _CounterPageState extends State<CounterPage> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('StatefulWidget')),
      body: Center(
        child: Text(
          'Counter $counter',
          style: const TextStyle(fontSize: 24),
        ),
      )
    );
  }
}