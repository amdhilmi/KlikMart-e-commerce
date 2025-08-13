import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_application_4/models/product.dart';

class ProductDetailPage extends StatelessWidget{
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,

            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(product.image, fit: BoxFit.cover,),
            ),
            actions: [
              IconButton
                (icon: const Icon(Icons.favorite_border),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.share),
                onPressed: () {},
              )
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      RatingBarIndicator(rating: product.rating,
                      itemBuilder: (context, index) => const Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),
                      itemCount: 5,
                      itemSize: 20.0,
                      direction: Axis.horizontal,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${product.rating}(120 reviews)',
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Description',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.description.isEmpty
                    ?'this is high-quality product made from premium materials.'
                    : product
                      .description,
                    style: const TextStyle(
                      color: Colors.grey,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16,),
                  const Text(
                    'Color',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildColorOption(Colors.blue, true),
                      _buildColorOption(Colors.red, false),
                      _buildColorOption(Colors.black, false),
                      _buildColorOption(Colors.green, false),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'size',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildSizeOption('S', false),
                      _buildSizeOption('M', true),
                      _buildSizeOption('L', false),
                      _buildSizeOption('XL', false),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Price',
                            style: TextStyle(color: Colors.grey),
                          ),
                          Text(
                            '\$${product.price.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurple,
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        width: 200,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: 
                            Colors.deepPurple,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                10
                              ),
                            ),
                          ),
                          onPressed: (){
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Product added to cart',
                                ),
                              ),
                            );
                          },
                          child: const Text(
                            'Add to Cart',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ), 
                      )
                    ],
                  )
                ],
              ),
              ),
          )
        ],
      ),
    );
  }
 }
 Widget _buildColorOption(Color color, bool selected) {
    // Container untuk membuat kotak/lingkaran warna
    return Container(
      // Margin kanan 12 pixel untuk jarak antar opsi
      margin: const EdgeInsets.only(right: 12),
      width: 40, // Lebar 40 pixel
      height: 40, // Tinggi 40 pixel
      decoration: BoxDecoration(
        color: color, // Warna sesuai parameter
        shape: BoxShape.circle, // Bentuk lingkaran
        // Border hanya muncul jika selected = true
        border: selected
            ? Border.all(color: Colors.deepPurple, width: 3) // Border ungu 3px
            : null, // Tidak ada border
      ),
      // Child hanya muncul jika selected = true
      child: selected
          ? const Center(
              // Icon check mark di tengah lingkaran
              child: Icon(Icons.check, color: Colors.white, size: 16),
            )
          : null, // Tidak ada child jika tidak selected
    );
  }

  // Method helper untuk membuat widget pilihan ukuran
  Widget _buildSizeOption(String size, bool selected) {
    // Container untuk kotak ukuran
    return Container(
      // Margin kanan 12 pixel
      margin: const EdgeInsets.only(right: 12),
      width: 40, // Lebar 40 pixel
      height: 40, // Tinggi 40 pixel
      decoration: BoxDecoration(
        // Background color berubah berdasarkan selected
        color: selected
            ? Colors
                  .deepPurple // Ungu jika selected
            : Colors.grey.withOpacity(0.2), // Abu-abu transparan jika tidak
        shape: BoxShape.circle, // Bentuk lingkaran
      ),
      child: Center(
        // Text ukuran di tengah lingkaran
        child: Text(
          size, // Text ukuran (S, M, L, XL)
          style: TextStyle(
            // Warna text berubah berdasarkan selected
            color: selected ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold, // Font tebal
          ),
        ),
      ),
    );
  }