import 'package:material_ui/material_ui.dart';

class CounterPage1 extends StatefulWidget {
  const CounterPage1({super.key});


  @override
  State<CounterPage1> createState() => _CounterPageState();


}

class _CounterPageState extends State<CounterPage1> {
  int counter = 0;
  bool isThere = false;

  void increment() {
    setState(() {
      counter++;
    });
  }

  void decrement() {
    setState(() {
      counter--;
      appear();
    });
  }

  void appear() {
    if (counter > 10) {
      isThere = true;
    }
    else if (counter < 10){
      isThere = false;
    }
  }
//void appear() {
//isThere = counter > 10;
// }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('StatefulWidget')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Counter: $counter',
                style: const TextStyle(fontSize: 28),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                  counter++;
                  appear();
                });
                  },
                child: const Text('Increment'),
              ),
              SizedBox(height: 10),
              ElevatedButton(onPressed: decrement, child: const Text('Decrement')),
              SizedBox(height: 30,),
              ElevatedButton(onPressed: () {
                print('Button pressed!');
              }, child: const Text('Click Me')),
              if(isThere)
                const Text(
                  'Counter is greater than 10',
                  style: TextStyle(
                    color: Colors.green,
                    fontSize:18,
                  ),
                )

            ],
          )
        )
    );
  }
}