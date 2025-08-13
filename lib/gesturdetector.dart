// Mengimpor package Flutter Material Design
import 'package:flutter/material.dart';

// Fungsi utama yang pertama dijalankan saat aplikasi dibuka
void main() {
  runApp(MyApp()); // Menjalankan widget MyApp sebagai root aplikasi
}

// Membuat class MyApp yang merupakan StatelessWidget
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // build() adalah method untuk membangun tampilan widget
    // Mengembalikan MaterialApp sebagai widget utama aplikasi
    return MaterialApp(
      home:
          GestureExample(), // Menentukan halaman pertama yang ditampilkan adalah GestureExample
    );
  }
}

// Membuat class GestureExample yang juga merupakan StatelessWidget
class GestureExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Scaffold digunakan sebagai struktur dasar halaman (memiliki AppBar dan body)
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'GestureDetector vs onPressed',
        ), // Menampilkan judul pada AppBar
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment
            .center, // Menempatkan children di tengah secara vertikal
        children: [
          // Widget Center untuk memposisikan child di tengah horizontal
          Center(
            child: GestureDetector(
              // GestureDetector digunakan untuk mendeteksi gesture (tap, double tap, dll) pada child-nya
              onTap: () {
                // Callback yang dijalankan saat Container di-tap
                print(
                  'Container di tap! (GestureDetector)',
                ); // Mencetak teks di console
              },
              child: Container(
                // Container sebagai widget yang dapat di-style
                padding: EdgeInsets.all(
                  20,
                ), // Memberikan padding di semua sisi sebesar 20
                color: Colors.blue, // Memberikan warna biru pada Container
                child: Text(
                  'Tap Me (GestureDetector)', // Teks yang ditampilkan di dalam Container
                  style: TextStyle(
                    color: Colors.white, // Warna teks putih
                    fontSize: 20, // Ukuran font 20
                  ),
                ),
              ),
            ),
          ),

          SizedBox(
            height: 40,
          ), // Memberikan jarak vertikal sebesar 40 antara widget sebelumnya dan berikutnya
          // Contoh penggunaan ElevatedButton dengan onPressed
          ElevatedButton(
            onPressed: () {
              // Callback yang dijalankan saat button ditekan
              print('Button ditekan! (onPressed)'); // Mencetak teks di console
            },
            child: Text(
              'Click Me (onPressed)', // Teks yang ditampilkan pada button
              style: TextStyle(fontSize: 20), // Ukuran font teks pada button
            ),
          ),
        ],
      ),
    );
  }
}

/*
===============================================
🔑 PERBEDAAN GestureDetector vs onPressed:
===============================================

1. GestureDetector:
   - Widget untuk mendeteksi berbagai gesture (tap, double tap, long press, drag).
   - Tidak memiliki tampilan sendiri.
   - Bisa membungkus widget apa saja seperti Container, Image, dll.

2. onPressed:
   - Merupakan property (callback) pada widget button tertentu.
   - Hanya untuk mendeteksi aksi tap pada button.
   - Sudah memiliki tampilan default (ElevatedButton, TextButton, IconButton).

===============================================
*/