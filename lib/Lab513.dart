import 'package:material_ui/material_ui.dart';

class studentList extends StatelessWidget {

  const studentList ({super.key});


  final List<String> names = const [
    "Ahmed",
    "Mohamed",
    "Aziz",

  ];


  @override
  Widget build(BuildContext context){
    return Scaffold (
      body: Center (
        child: ListView.builder( // build rows as needed

          itemCount: names.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(names[index],),
              leading: Icon(Icons.person)
            );


          },
        )
      )
    );


  }



}