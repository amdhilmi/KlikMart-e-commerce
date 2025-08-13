import 'package:flutter/material.dart';
import 'package:flutter_application_4/chat_detail_page.dart';

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Latar belakang halaman berwarna krem
      backgroundColor:  Colors.white70,
      appBar: AppBar(
        title: const Text(
          'Messages',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        // Latar belakang AppBar berwarna oranye
        backgroundColor: const Color(0xFF1F1F1F),
        elevation: 0, // Menghilangkan bayangan AppBar
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: 5,
        itemBuilder: (context, index) {
          final bool isUnread = index == 0;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ChatDetailPage()),
                );
              },
              // Menggunakan Card untuk tampilan yang lebih modern dengan sudut membulat
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: isUnread
                        ? Colors.white
                        : const Color.fromARGB(1, 1, 1, 1), // Kombinasi warna krem yang lebih terang
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      // Avatar toko
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: const Color(0xFF1F1F1F),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/shop.jpg', // Pastikan path ini benar
                            width: 56,
                            height: 56,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                Icons.store,
                                color: Colors.white70,
                                size: 30,
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Nama dan pesan chat
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              index == 0 ? 'Customer Service' : 'Fashion Store ${index + 1}',
                              style: TextStyle(
                                fontWeight: isUnread ? FontWeight.bold : FontWeight.w500,
                                fontSize: 16,
                                color: isUnread ? Color(0xFF03DAC6) : Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              isUnread ? 'Hello, how can I help you?' : 'Your order has been shipped',
                              style: TextStyle(
                                fontWeight: isUnread ? FontWeight.bold : FontWeight.normal,
                                color: isUnread ? const Color(0xFF1F1F1F) : Colors.grey[600],
                                fontSize: 14,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      // Waktu dan indikator belum terbaca
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '${index + 1}h ago',
                            style: TextStyle(
                              color: isUnread ? const Color(0xFF1F1F1F) : Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                          if (isUnread)
                            Container(
                              margin: const EdgeInsets.only(top: 4),
                              width: 12,
                              height: 12,
                              decoration: const BoxDecoration(
                                color: const Color(0xFF1F1F1F),
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// Dummy page for navigation to make the code complete and runnable
class ChatDetailPage extends StatelessWidget {
  const ChatDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat Detail'),
        backgroundColor: const Color(0xFF1F1F1F),
      ),
      body: const Center(
        child: Text('Ini adalah halaman detail chat.'),
      ),
    );
  }
}