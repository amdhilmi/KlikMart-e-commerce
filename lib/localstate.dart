import 'package:flutter/material.dart';

void main () {
  runApp(MyApp());
}

  class MyApp extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        home: StateExample(),
      );
    }
  }

  class StateExample extends StatefulWidget {
    @override
    _StateExampleState createState() => _StateExampleState();
  }

  class _StateExampleState extends State<StateExample> {
    String _message =
    'Halo, Dunia';

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: Text('State lokal Simpel'),
        ),
          body: Center(
            child: Column(
              mainAxisAlignment: 
              MainAxisAlignment.center,
              children: [
                Text(
                  _message,
                  style: TextStyle(height: 20),
                ),
                SizedBox(height: 20,),
                ElevatedButton(
                  onPressed:() {
                  setState(() {_message = 'hai';  
                  });
                  }, 
                   child: Text('message ganti'))
              ],
            ),
          ),
        );
    }
  }
