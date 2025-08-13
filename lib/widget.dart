import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Widget Dasar Flutter')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ini Adalah Widget Text',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),

              // Gambar dari asset
              Image.asset(
                'assets/image/unnamed.jpg',
                width: 100,
                height: 100,
              ),

              SizedBox(height: 16),

              // Gambar dari internet (URL valid)
              Image.network(
                'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
                height: 100,
              ),

              SizedBox(height: 16),

              Row(
                children: [
                  Icon(Icons.favorite, color: Colors.red),
                  SizedBox(width: 8),
                  Text('Ini Icon Hati'),

                  SizedBox(width: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ElevatedButton(onPressed: (){}, child: Text('Elevated')),
                      TextButton(onPressed: (){}, child: Text('Text')),
                      OutlinedButton(onPressed: (){}, child: Text('OutLined')),
                    ],
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  } 
}