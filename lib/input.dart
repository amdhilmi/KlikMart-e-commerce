// Mengimpor package Flutter Material Design yang berisi widget dan komponen UI siap pakai
import 'package:flutter/material.dart';

// Fungsi main, titik awal eksekusi aplikasi Flutter
void main() {
  runApp(MyApp()); // Menjalankan widget MyApp sebagai aplikasi utama
}

// Membuat class MyApp yang merupakan StatelessWidget
class MyApp extends StatelessWidget {
  // Override method build untuk membangun UI
  @override
  Widget build(BuildContext context) {
    // Mengembalikan MaterialApp sebagai root widget
    return MaterialApp(
      home:
          InputExample(), // Menentukan halaman pertama yang ditampilkan adalah InputExample
    );
  }
}

// Membuat class InputExample yang merupakan StatefulWidget
// Digunakan ketika ada data di dalamnya yang dapat berubah (stateful)
class InputExample extends StatefulWidget {
  // Membuat state untuk InputExample
  @override
  _InputExampleState createState() => _InputExampleState();
}

// Membuat class state untuk InputExample
class _InputExampleState extends State<InputExample> {
  // Membuat controller untuk TextField, berguna untuk mengambil nilai input
  TextEditingController _controller = TextEditingController();

  // Membuat variabel String untuk menyimpan teks yang akan ditampilkan ke layar
  String _displayText = '';

  // Override method build untuk membangun tampilan widget
  @override
  Widget build(BuildContext context) {
    // Scaffold adalah struktur dasar halaman yang menyediakan AppBar dan body
    return Scaffold(
      appBar: AppBar(
        title: Text('Input Pengguna Simple'), // Menampilkan judul di AppBar
      ),
      body: Column(
        // Menentukan agar children berada di tengah vertikal
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Membuat TextField untuk input pengguna
          TextField(
            controller:
                _controller, // Menghubungkan controller ke TextField untuk mengambil input
            decoration: InputDecoration(
              hintText: 'Masukkan nama', // Placeholder di dalam TextField
            ),
          ),
          // Membuat ElevatedButton untuk aksi menampilkan input
          ElevatedButton(
            onPressed: () {
              // Callback yang dijalankan saat button ditekan
              setState(() {
                // setState digunakan untuk memberitahu Flutter bahwa state telah berubah dan UI perlu diperbarui
                _displayText = _controller
                    .text; // Mengambil teks dari TextField dan menyimpannya ke _displayText
              });
            },
            child: Text('Tampilkan'), // Teks yang muncul di dalam button
          ),
          // Menampilkan teks hasil input pengguna
          Text(
            'Halo, $_displayText', // Menampilkan string 'Halo,' diikuti input user
          ),
        ],
      ),
    );
  }
}