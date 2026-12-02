import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:untitled/Lab54.dart';
import 'package:untitled/SLogin.dart';
import 'package:untitled/fbtest.dart';
import 'package:untitled/firebase_options.dart';
import 'Lab513.dart';
import 'Lab91.dart';
import 'Login.dart';
import 'SRegister.dart';
import 'lab51.dart';
import 'lab512.dart';
import 'lab53.dart';
import 'test.dart';
import 'lab4.dart';
import 'lab41.dart';
import 'lab42.dart';
import 'lab43.dart';
import 'lab44.dart';
import 'lab45.dart';
import 'lab52.dart';
import 'lab511.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'SLogin.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'lab10.dart';
import 'lab101.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

// ---------------------------------------------------

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:   Forms(),
    );
  }
}


class Registeration extends StatefulWidget {
  const Registeration({super.key, required this.title});

  final String title;
  @override
  State<Registeration> createState() => _RegisterationState();
}

class _RegisterationState extends State<Registeration> {
  Map userData = {};
  final _formkey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register'),
      ),
      body: Padding(
          padding: EdgeInsets.all(20),
          child:
          Column(
              children: [
                Center(
                  child:
                  Icon(Icons.person_add,
                    size: 100,
                    color: Colors.blue,
                  ),

                ),
                const SizedBox(height: 25),

                TextField(
                  decoration: InputDecoration(
                    labelText: 'First Name',
                    hintText: 'Enter your first name',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 25),

                TextField(
                  decoration: InputDecoration(
                    labelText: 'Last Name',
                    hintText: 'Enter your last name',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 25),

                TextField(
                  decoration: InputDecoration(
                    labelText: 'Email',
                    hintText: 'Enter your Email',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 25),

                TextField(
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'Enter your password',
                    prefixIcon: Icon(Icons.password),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 25),

                ElevatedButton(
                  onPressed: () {
                    print('Register button Pressed');
                  },
                  child: const Text(
                    'Register',
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),

                )
              ]
          )

      ),

    );
  }
}