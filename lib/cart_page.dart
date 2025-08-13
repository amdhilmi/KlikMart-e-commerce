import 'package:flutter/material.dart';

// Dummy models to make the code runnable
// These models are defined here for self-containment of the CartPage code.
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

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // Data produk dummy yang sama dengan HomePage untuk konsistensi
  final List<Product> _availableProducts = [
    Product(
      id: '1',
      name: 'Adidas OOs Campus',
      price: 1000000, // Menggunakan angka langsung untuk harga
      image: 'assets/image/adidasOOs.jpg',
      rating: 4.8,
      description: 'Sepatu Adidas OOs Campus, nyaman dipakai dan stylish. Cocok untuk kegiatan sehari-hari.',
      ukuran: ['39', '40', '41', '42', '43'],
      warna: [
        {'nama': 'Grey', 'kode': const Color(0xFF808080)},
        {'nama': 'Navy', 'kode': const Color(0xFF000080)},
        {'nama': 'Cream', 'kode': const Color(0xFFF5F5DC)},
      ],
    ),
    Product(
      id: '2',
      name: 'Adidas Samba',
      price: 1200000,
      image: 'assets/image/adidasSamba.jpg',
      rating: 4.7,
      description: 'Adidas Samba, sepatu klasik yang tak lekang oleh waktu. Sempurna untuk tampilan kasual.',
      ukuran: ['38', '39', '40', '41', '42'],
      warna: [
        {'nama': 'Black', 'kode': const Color(0xFF000000)},
        {'nama': 'White', 'kode': const Color(0xFFFFFFFF)},
      ],
    ),
    Product(
      id: '3',
      name: 'Nike Air Jordan Low SE University',
      price: 2000000,
      image: 'assets/image/nike.jpg',
      rating: 4.9,
      description: 'Nike Air Jordan Low SE University, edisi khusus dengan desain ikonik. Wajib punya untuk para kolektor.',
      ukuran: ['40', '41', '42', '43', '44'],
      warna: [
        {'nama': 'Red', 'kode': const Color(0xFFFF0000)},
        {'nama': 'Blue', 'kode': const Color(0xFF0000FF)},
      ],
    ),
    Product(
      id: '4',
      name: 'Nike Air Jordan Low Paris',
      price: 1500000,
      image: 'assets/image/nike2.jpg',
      rating: 4.6,
      description: 'Nike Air Jordan Low Paris, desain elegan yang terinspirasi dari kota Paris. Nyaman dan fashionable.',
      ukuran: ['39', '40', '41', '42'],
      warna: [
        {'nama': 'Grey', 'kode': const Color(0xFF808080)},
        {'nama': 'White', 'kode': const Color(0xFFFFFFFF)},
      ],
    ),
  ];

  // Data dummy keranjang belanja, menggunakan produk dari _availableProducts
  late final List<CartItem> _cartItems;

  @override
  void initState() {
    super.initState();
    _cartItems = [
      CartItem(
        product: _availableProducts[0], // Adidas OOs Campus
        quantity: 1,
        size: '41',
        color: _availableProducts[0].warna[0]['kode'], // Grey
      ),
      CartItem(
        product: _availableProducts[1], // Adidas Samba
        quantity: 2,
        size: '40',
        color: _availableProducts[1].warna[1]['kode'], // White
      ),
      CartItem(
        product: _availableProducts[2], // Nike Air Jordan Low SE University
        quantity: 1,
        size: '42',
        color: _availableProducts[2].warna[0]['kode'], // Red
      ),
    ];
  }

  // Metode untuk menghitung total harga
  double get _totalPrice {
    return _cartItems.fold(
      0,
      (sum, item) => sum + (item.product.price * item.quantity),
    );
  }

  // Metode untuk menghitung total akhir termasuk ongkos kirim
  double get _finalPrice {
    const shipping = 50000; // Contoh ongkos kirim
    return _totalPrice + shipping;
  }

  // Metode untuk menghapus item dari keranjang
  void _removeItem(int index) {
    setState(() {
      _cartItems.removeAt(index);
    });
  }

  // Metode untuk mengubah kuantitas item
  void _changeQuantity(int index, int change) {
    setState(() {
      if (_cartItems[index].quantity + change > 0) {
        _cartItems[index].quantity += change;
      }
    });
  }

  // Helper untuk format harga IDR
  String _formatPrice(double price) {
    return 'Rp ${price.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      appBar: AppBar(
        title: const Text(
          'My Cart',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1F1F1F),
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: _cartItems.isEmpty
                ? const Center(
                    child: Text(
                      'Keranjang belanja Anda kosong!',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black54,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: _cartItems.length,
                    itemBuilder: (context, index) {
                      final item = _cartItems[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Gambar produk
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.asset(
                                    item.product.image,
                                    width: 100,
                                    height: 100,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        width: 100,
                                        height: 100,
                                        color: Colors.grey[200],
                                        child: const Icon(Icons.shopping_bag, color: Colors.grey, size: 50),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Nama produk
                                      Text(
                                        item.product.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      // Ukuran dan warna
                                      Text(
                                        'Size: ${item.size}',
                                        style: const TextStyle(color: Colors.grey),
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Container(
                                            width: 16,
                                            height: 16,
                                            decoration: BoxDecoration(
                                              color: item.color,
                                              shape: BoxShape.circle,
                                              border: Border.all(color: Colors.grey),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            _formatPrice(item.product.price), // Format harga
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                              color: const Color(0xFF1F1F1F),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                // Tombol hapus dan kuantitas
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.close, color: Colors.grey),
                                      onPressed: () => _removeItem(index),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.grey[200],
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        children: [
                                          IconButton(
                                            icon: const Icon(Icons.remove, size: 16),
                                            onPressed: () => _changeQuantity(index, -1),
                                          ),
                                          Text(
                                            item.quantity.toString(),
                                            style: const TextStyle(fontWeight: FontWeight.bold),
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.add, size: 16),
                                            onPressed: () => _changeQuantity(index, 1),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
          // Bagian ringkasan total
          Card(
            margin: const EdgeInsets.all(16),
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _buildPriceRow('Subtotal', _formatPrice(_totalPrice), Colors.black),
                  _buildPriceRow('Shipping', _formatPrice(50000), Colors.black), // Ongkos kirim
                  const Divider(),
                  _buildPriceRow(
                    'Total',
                    _formatPrice(_finalPrice),
                    const Color(0xFF1F1F1F),
                    isTotal: true,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1F1F1F),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: _cartItems.isEmpty ? null : () {
                        // Logika untuk proses checkout
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Melanjutkan ke pembayaran!')),
                        );
                      },
                      child: const Text(
                        'CHECKOUT',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget helper untuk baris harga
  Widget _buildPriceRow(String label, String value, Color color, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 18 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: color,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 20 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
