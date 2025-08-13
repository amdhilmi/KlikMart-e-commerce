import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stateless Widget Example',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Stateless Widget Example'),
        ),
        body: const Center(
          child: Text(
            'This is a stateless widget.',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  } 
}

void main (){
  runApp(const MyApp());
}