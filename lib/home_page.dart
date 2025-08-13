import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter_application_4/cart_page.dart';
import 'package:flutter_application_4/chat_detail_page.dart';
import 'package:flutter_application_4/chat_list.dart';
import 'package:flutter_application_4/profile.dart';

void main() {
  runApp(const MyApp());
}

// Define a cool color palette for a dark theme
const Color primaryDarkColor = Color(0xFF121212);
const Color cardDarkColor = Color(0xFF1E1E1E);
const Color accentColor = Color(0xFF03DAC6); // A vibrant cyan accent
const Color textColor = Colors.white;
const Color mutedTextColor = Color(0xFFBBBBBB);

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MODRIFT',
      theme: ThemeData(
        visualDensity: VisualDensity.adaptivePlatformDensity,
        scaffoldBackgroundColor: primaryDarkColor,
        // Using a dark theme for a modern look
        brightness: Brightness.dark,
        appBarTheme: const AppBarTheme(
          backgroundColor: cardDarkColor,
          foregroundColor: textColor,
        ),
      ),
      home: const HomePage(),
    );
  }
}

// Dummy models for Product and CartItem
class Product {
  final String id;
  final String name;
  final double price;
  final String image; // Path to the image asset
  final double rating;
  final String description;
  final List<String> ukuran;
  final List<Map<String, dynamic>> warna;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.rating,
    required this.description,
    required this.ukuran,
    required this.warna,
  });
}

class CartItem {
  final Product product;
  int quantity;
  final String size;
  final Color color; // Storing Color object directly

  CartItem({
    required this.product,
    required this.quantity,
    required this.size,
    required this.color,
  });
}

// Halaman Utama Aplikasi Toko Online
class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  List<Map<String, dynamic>> produkList = [
    {
      'nama': 'Adidas OOs Campus',
      'harga': 'Rp 1.000.000',
      'gambar': 'assets/image/adidasOOs.jpg',
      'deskripsi': 'Sepatu Adidas OOs Campus, nyaman dipakai dan stylish. Cocok untuk kegiatan sehari-hari.',
      'ukuran': ['39', '40', '41', '42', '43'],
      'warna': [
        {'nama': 'Grey', 'kode': const Color(0xFF808080)},
        {'nama': 'Navy', 'kode': const Color(0xFF000080)},
        {'nama': 'White', 'kode': const Color(0xFFFFFFFF)},
      ],
    },
    {
      'nama': 'Adidas Samba',
      'harga': 'Rp 1.200.000',
      'gambar': 'assets/image/adidasSamba.jpg',
      'deskripsi': 'Adidas Samba, sepatu klasik yang tak lekang oleh waktu. Sempurna untuk tampilan kasual.',
      'ukuran': ['38', '39', '40', '41', '42'],
      'warna': [
        {'nama': 'Black', 'kode': const Color(0xFF000000)},
        {'nama': 'White', 'kode': const Color(0xFFFFFFFF)},
      ],
    },
    {
      'nama': 'Air Jordan Low SE',
      'harga': 'Rp 2.000.000',
      'gambar': 'assets/image/nike.jpg',
      'deskripsi': 'Nike Air Jordan Low SE University, edisi khusus dengan desain ikonik. Wajib punya untuk para kolektor.',
      'ukuran': ['40', '41', '42', '43', '44'],
      'warna': [
        {'nama': 'Red', 'kode': const Color(0xFFFF0000)},
        {'nama': 'Blue', 'kode': const Color(0xFF0000FF)},
      ],
    },
    {
      'nama': 'Air Jordan Low Paris',
      'harga': 'Rp 1.500.000',
      'gambar': 'assets/image/nike2.jpg',
      'deskripsi': 'Nike Air Jordan Low Paris, desain elegan yang terinspirasi dari kota Paris. Nyaman dan fashionable.',
      'ukuran': ['39', '40', '41', '42'],
      'warna': [
        {'nama': 'Grey', 'kode': const Color(0xFF808080)},
        {'nama': 'White', 'kode': const Color(0xFFFFFFFF)},
      ],
    },
    {
      'nama': 'Nike Air Jordan 1Mid',
      'harga': 'Rp 3.000.000',
      'gambar': 'assets/image/jordanmid.jpg',
      'deskripsi': 'Nike Air Jordan 1Mid, sepatu basket klasik dengan sentuhan modern. Cocok untuk gaya streetwear.',
      'ukuran': ['41', '42', '43', '44'],
      'warna': [
        {'nama': 'Black', 'kode': const Color(0xFF000000)},
        {'nama': 'Red', 'kode': const Color(0xFFFF0000)},
      ],
    },
    {
      'nama': 'Nike Air Jordan Retro',
      'harga': 'Rp 3.500.000',
      'gambar': 'assets/image/jordanretro.jpg',
      'deskripsi': 'Nike Air Jordan Retro, reproduksi model ikonik dari masa lalu. Desain yang timeless dan berharga.',
      'ukuran': ['42', '43', '44', '45'],
      'warna': [
        {'nama': 'Black', 'kode': const Color(0xFF000000)},
        {'nama': 'Blue', 'kode': const Color(0xFF0000FF)},
      ],
    },
  ];

  Widget _buildCategoryItem(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: cardDarkColor, // Dark grey background for icons
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: accentColor), // Accent color for icons
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: cardDarkColor), // White text for labels
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 44, 44, 44), // Dark background
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'KlikMart',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: cardDarkColor, // Slightly lighter dark grey for app bar
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: accentColor), // Accent color for cart icon
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Keranjang belanja dibuka!')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              Container(
                decoration: BoxDecoration(
                  color: cardDarkColor, // Dark background for search bar
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const TextField(
                  style: TextStyle(color: textColor),
                  decoration: InputDecoration(
                    hintText: 'Cari produk...',
                    hintStyle: TextStyle(color: mutedTextColor),
                    prefixIcon: Icon(Icons.search, color: mutedTextColor),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Bagian Promosi/Diskon
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/image/diskon.png', // Menggunakan gambar diskon
                  width: double.infinity,
                  height: 150, // Tinggi yang disesuaikan
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: 150,
                      color: cardDarkColor, // Dark grey fallback
                      child: const Center(
                        child: Text(
                          'Special Discount!',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: accentColor, // Accent color for text
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              // Kategori
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildCategoryItem(Icons.grid_view, 'Category'),
                  _buildCategoryItem(Icons.compare_arrows, 'Compare'),
                  _buildCategoryItem(Icons.local_shipping, 'Shipping'),
                  _buildCategoryItem(Icons.more_horiz, 'Others'),
                ],
              ),
              const SizedBox(height: 24),
              // New Arrivals
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'New Arrivals',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: accentColor),
                  ),
                  TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Melihat semua produk baru...')),
                      );
                    },
                    child: const Text(
                      'View All',
                      style: TextStyle(color: Color(0xFF03DAC6)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Grid produk
              SizedBox(
                height: 400,
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.8,
                  ),
                  itemCount: produkList.length,
                  itemBuilder: (context, index) {
                    return Card(
                      elevation: 4,
                      color: cardDarkColor, // Dark grey card background
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                produk: produkList[index],
                              ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Align(
                                alignment: Alignment.topRight,
                                child: IconButton(
                                  icon: const Icon(Icons.favorite_border, color: mutedTextColor),
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('${produkList[index]['nama']} ditambahkan ke favorit!')),
                                    );
                                  },
                                ),
                              ),
                              Center(
                                child: Image.asset(
                                  produkList[index]['gambar'],
                                  width: 100,
                                  height: 100,
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      width: 100,
                                      height: 100,
                                      color: cardDarkColor, // Dark grey fallback
                                      child: const Icon(
                                        Icons.image_not_supported,
                                        size: 30,
                                        color: mutedTextColor,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const Spacer(),
                              Text(
                                produkList[index]['nama'],
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: textColor,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                produkList[index]['harga'],
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: accentColor, // Accent color for price
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CurvedNavigationBar(
        index: _currentIndex,
        height: 60.0,
        items: const [
          Icon(Icons.home, size: 30, color: textColor),
          Icon(Icons.chat, size: 30, color: textColor),
          Icon(Icons.shopping_cart, size: 30, color: textColor),
          Icon(Icons.person, size: 30, color: textColor),
        ],
        color: cardDarkColor,
        buttonBackgroundColor: accentColor,
        backgroundColor: Colors.transparent,
        animationCurve: Curves.easeInOut,
        animationDuration: const Duration(milliseconds: 300),
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });

          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ChatListPage()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartPage()),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfilePage()),
            );
          }
        },
      ),
    );
  }
}



// Halaman Detail Produk
class ProductDetailPage extends StatefulWidget {
  final Map<String, dynamic> produk;

  const ProductDetailPage({
    Key? key,
    required this.produk,
  }) : super(key: key);

  @override
  _ProductDetailPageState createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  String? _ukuranTerpilih;
  Color? _warnaTerpilih;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryDarkColor, // Dark background
      appBar: AppBar(
        title: Text(
          widget.produk['nama'],
          style: const TextStyle(color: textColor),
        ),
        backgroundColor: cardDarkColor, // Slightly lighter dark grey for app bar
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(
              widget.produk['gambar'],
              fit: BoxFit.cover,
              height: 300,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 300,
                  color: cardDarkColor,
                  child: const Icon(
                    Icons.image_not_supported,
                    size: 80,
                    color: mutedTextColor,
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.produk['nama'],
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.produk['harga'],
                    style: const TextStyle(
                      fontSize: 24,
                      color: accentColor, // Accent color for price
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Pilih Ukuran:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8.0,
                    children: (widget.produk['ukuran'] as List<String>).map((size) {
                      return ChoiceChip(
                        label: Text(size),
                        selected: _ukuranTerpilih == size,
                        onSelected: (bool selected) {
                          setState(() {
                            _ukuranTerpilih = selected ? size : null;
                          });
                        },
                        selectedColor: accentColor,
                        labelStyle: TextStyle(
                          color: _ukuranTerpilih == size ? primaryDarkColor : textColor,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(
                            color: _ukuranTerpilih == size ? accentColor : cardDarkColor,
                          ),
                        ),
                        backgroundColor: cardDarkColor,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Pilih Warna:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8.0,
                    children: (widget.produk['warna'] as List<Map<String, dynamic>>).map((warna) {
                      return ChoiceChip(
                        avatar: CircleAvatar(
                          backgroundColor: warna['kode'],
                          radius: 12,
                          child: _warnaTerpilih == warna['kode']
                              ? const Icon(Icons.check, size: 16, color: cardDarkColor)
                              : null,
                        ),
                        label: Text(warna['nama']),
                        selected: _warnaTerpilih == warna['kode'],
                        onSelected: (bool selected) {
                          setState(() {
                            _warnaTerpilih = selected ? warna['kode'] : null;
                          });
                        },
                        selectedColor: accentColor,
                        labelStyle: TextStyle(
                          color: _warnaTerpilih == warna['kode'] ? primaryDarkColor : textColor,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(
                            color: _warnaTerpilih == warna['kode'] ? accentColor : cardDarkColor,
                          ),
                        ),
                        backgroundColor: cardDarkColor,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Deskripsi Produk:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.produk['deskripsi'],
                    style: const TextStyle(fontSize: 16, color: mutedTextColor),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: (_ukuranTerpilih == null || _warnaTerpilih == null)
                              ? null
                              : () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        '${widget.produk['nama']} (ukuran $_ukuranTerpilih, warna ${_findColorName(_warnaTerpilih)}) ditambahkan ke keranjang!',
                                      ),
                                    ),
                                  );
                                },
                          icon: const Icon(Icons.shopping_cart),
                          label: const Text('Tambah ke Keranjang'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: accentColor,
                            foregroundColor: primaryDarkColor,
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      IconButton(
                        icon: const Icon(Icons.favorite_border),
                        color: mutedTextColor,
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${widget.produk['nama']} ditambahkan ke favorit!'),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CurvedNavigationBar(
        height: 60.0,
        items: const [
          Icon(Icons.home, size: 30, color: textColor),
          Icon(Icons.chat, size: 30, color: textColor),
          Icon(Icons.shopping_cart, size: 30, color: textColor),
          Icon(Icons.person, size: 30, color: textColor),
        ],
        color: cardDarkColor,
        buttonBackgroundColor: accentColor,
        backgroundColor: Colors.transparent,
        animationCurve: Curves.easeInOut,
        animationDuration: const Duration(milliseconds: 300),
        onTap: (index) {
          setState(() {
          });

          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ChatListPage()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartPage()),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfilePage()),
            );
          }
        },
      ),
    );
  }

  String _findColorName(Color? color) {
    if (color == null) {
      return '';
    }
    final List<Map<String, dynamic>> warnaList = widget.produk['warna'];
    for (var warna in warnaList) {
      if (warna['kode'] == color) {
        return warna['nama'];
      }
    }
    return '';
  }
}
