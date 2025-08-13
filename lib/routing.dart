import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      home: HomeScreen(),
    ),
  );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("halaman utama"),
        backgroundColor:
        Colors.blueAccent,
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text('pergi ke halam ke dua'),
          onPressed: () {
          Navigator.push(

            context,
            MaterialPageRoute(builder: (context) => const SecondScreen(),
            ),
          );
          },
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("halaman kedua"),
        backgroundColor: 
        Colors.greenAccent,
      ),
      body: Center(
        child: ElevatedButton(child: const Text('kembali ke halaman pertama'),
        onPressed: () {
          Navigator.pop(context);
        },
        ),
      ),
    );
  }
}