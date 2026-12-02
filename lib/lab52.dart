import 'package:material_ui/material_ui.dart';


class Lists extends StatelessWidget{
  const Lists ({super.key});


  final List<String> names = const [
    "Aziz",
    "Ahmed",
    "Mohamed",
  ];



  @override
  Widget build(BuildContext context){

    return Scaffold(
      body: Center(
        child: ListView.builder(
          itemCount: names.length,
          itemBuilder: (context, index){
            return ListTile (
              leading: const Icon(Icons.person),
              title: Text(names[index])
            );
          },
        ),
      ),
    );


  }


}