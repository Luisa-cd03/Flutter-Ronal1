import 'package:flutter/material.dart';

void main() {
  runApp(app001());
}

class app001 extends StatelessWidget {
  const app001 ({super.key});

  @override

  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Mi primera app",
      home: Text("ADSO"),
    );
  }
 
}