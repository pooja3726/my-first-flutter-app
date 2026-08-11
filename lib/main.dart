import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String message = "Hello Pooja";

  void changeMessage() {
    setState(() {
      message = "Welcome to Flutter!";
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("My First Flutter App")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(message, style: TextStyle(fontSize: 28)),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: changeMessage,
                child: Text("Change Text"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
