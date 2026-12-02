import 'package:material_ui/material_ui.dart';


class hidepassword extends StatefulWidget {
  const hidepassword ({super.key});

  @override
  State<hidepassword> createState() => _hidepasswordState();





}

class _hidepasswordState extends State<hidepassword> {

  bool hidepassword = true;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Password Test"),


      ),

      body: Padding(padding: EdgeInsets.all(20.0),
      child: Center(
        child: TextField(
          obscureText: hidepassword,
          decoration: InputDecoration(
            labelText: "Enter your password",
            border: OutlineInputBorder(),
            suffixIcon: IconButton(
              icon:Icon(
                hidepassword ? Icons.visibility_off : Icons.visibility,
            ),
              onPressed: () {
                setState(() {
                  hidepassword = !hidepassword;
                });
              },
            )
          ),
        ),
      ),),
    );
  }

}