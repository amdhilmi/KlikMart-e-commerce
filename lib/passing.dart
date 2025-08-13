// import 'package:flutter/material.dart';

// void main() {
//   runApp(
//     const MaterialApp(
//       home: HomeScreen(),
//     ),
//   );
// }

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Halaman Utama (passing data)"),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: Center(
//         child: ElevatedButton(
//           child: const Text('Pergi ke Halaman Kedua'),
//           onPressed: () {
//             String booktitle = 'the hobbit';
//             String author = 'J.R.R. Tolkien';

//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => const SecondScreenPassing(data: 'Data dari Halaman Utama'),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }