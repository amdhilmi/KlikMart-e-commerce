import 'package:flutter/material.dart'; // Mengimpor pustaka Flutter Material Design

void main() {
  runApp(MyApp()); // Menjalankan aplikasi dengan widget MyApp sebagai root
}

// Widget utama aplikasi, bersifat statis (UI-nya tidak berubah)
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Widgets Demo', // Judul aplikasi
      home: Scaffold(
        // Struktur dasar halaman
        appBar: AppBar(
          title: Text('Demo Widget Lengkap'), // Judul pada AppBar
        ),

        // Body dengan padding di sekelilingnya
        body: Padding(
          padding: const EdgeInsets.all(16.0), // Padding 16 di semua sisi
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start, // Posisi mulai dari kiri
            children: [
              // ===== Widget Text =====
              Text(
                'Ini adalah Text',
                style: TextStyle(
                  fontSize: 20, // Ukuran teks
                  fontWeight: FontWeight.bold, // Teks tebal
                ),
              ),

              SizedBox(height: 16), // Jarak antar widget
              // ===== Widget Image di tengah =====
              Center(
                child: Image.network(
                  'https://cdn.prod.website-files.com/6100d0111a4ed76bc1b9fd54/62ba7b7f547a660f37c11826_flutter%201.png',
                  height: 100, // Tinggi gambar 100
                ),
              ),

              SizedBox(height: 16),

              // ===== Row dengan Icon dan Text =====
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber), // Ikon bintang kuning
                  SizedBox(width: 8), // Jarak antar ikon dan teks
                  Text('Ini Icon Bintang'),
                ],
              ),

              SizedBox(height: 16),

              // ===== Container =====
              Container(
                padding: EdgeInsets.all(12),
                color: Colors.blue[100], // Warna latar biru muda
                child: Text(
                  'Ini di dalam Container',
                  style: TextStyle(fontSize: 16),
                ),
              ),

              SizedBox(height: 16),

              // ===== TextField (Input Teks) ONCHANGE =====
              TextField(
                decoration: InputDecoration(
                  labelText: 'Ketik sesuatu', // Label di atas input
                  border: OutlineInputBorder(), // Border di sekitar input
                ),
                onChanged: (value) {
                  // Dipanggil setiap kali teks berubah
                  print('Teks sekarang: $value');
                },
              ),

              SizedBox(height: 16),

              // ===== Row berisi 3 tombol (ONPRESS) =====
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceAround, // Tombol berjajar rata
                children: [
                  ElevatedButton(
                    onPressed: () {
                      print('Tombol Elevated ditekan');
                    },
                    child: Text('Elevated'),
                  ),
                  TextButton(
                    onPressed: () {
                      print('Tombol Text ditekan');
                    },
                    child: Text('Text'),
                  ),
                  OutlinedButton(
                    onPressed: () {
                      print('Tombol Outlined ditekan');
                    },
                    child: Text('Outlined'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

