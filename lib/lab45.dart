import 'package:material_ui/material_ui.dart';

class Message extends StatefulWidget {
  const Message({super.key});

  @override
  State<Message> createState() => _MessageState();
}

class _MessageState extends State<Message> {

  bool isLoggedIn = false;
  bool isLoading = false;

  String getStatusMessage() {
    if(isLoading) {
      return 'Loading..';
    }
    else if  (isLoggedIn){
      return 'Welcome Back';
    }
    else {
      return 'Please Login';
    }
  }

  void toggleLoading() {
    setState(() => isLoading = !isLoading);
  }

  void toggleLogin() {
    setState(() => isLoggedIn = !isLoggedIn);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Test")
      ),
      body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(getStatusMessage(), style: const TextStyle(fontSize: 28)),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: toggleLogin,
                child: Text(isLoggedIn ? 'Log out' : 'Log in'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: toggleLoading,
                child: Text(isLoading ? 'Stop loading' : 'Start loading'),
              ),
              const SizedBox(height: 24),
              Text('isLoggedIn: $isLoggedIn   isLoading: $isLoading'),
            ],
      )
      )
    );
  }
}