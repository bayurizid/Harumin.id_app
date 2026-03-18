import 'package:flutter/material.dart';
import '../models/parfum_model.dart';
import '../pages/detail_page.dart';

class ParfumCard extends StatefulWidget {
  final Parfum parfum;

  const ParfumCard({super.key, required this.parfum});

  @override
  State<ParfumCard> createState() => _ParfumCardState();
}

class _ParfumCardState extends State<ParfumCard> {
  bool isFavorite = false;

  /// 🔥 FORMAT RUPIAH (PAKAI TITIK)
  String formatRupiah(int number) {
    String result = number.toString();
    final chars = result.split('').reversed.toList();

    List<String> formatted = [];
    for (int i = 0; i < chars.length; i++) {
      if (i != 0 && i % 3 == 0) {
        formatted.add('.');
      }
      formatted.add(chars[i]);
    }

    return formatted.reversed.join();
  }

  @override
  Widget build(BuildContext context) {
    final parfum = widget.parfum;

    return InkWell(
      borderRadius: BorderRadius.circular(16),

      /// 🔥 NAVIGASI KE DETAIL PAGE
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailPage(parfum: parfum),
          ),
        );
      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),

          /// 🔥 SHADOW HALUS
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ================= IMAGE + OVERLAY =================
            Expanded(
              child: Stack(
                children: [
                  /// 🖼️ IMAGE (FADE JIKA HABIS)
                  Positioned.fill(
                    child: Center(
                      child: Opacity(
                        opacity: parfum.stock == 0 ? 0.4 : 1,
                        child: Image.asset(
                          parfum.image,
                          fit: BoxFit.contain,
                          color: parfum.stock == 0
                              ? Colors.white.withOpacity(0.3)
                              : null,
                          colorBlendMode:
                              parfum.stock == 0 ? BlendMode.lighten : null,
                        ),
                      ),
                    ),
                  ),

                  /// ❤️ WISHLIST
                  Positioned(
                    top: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isFavorite = !isFavorite;
                        });
                      },
                      child: Icon(
                        isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: isFavorite ? Colors.red : Colors.grey,
                      ),
                    ),
                  ),

                  /// 🚫 STOK HABIS
                  if (parfum.stock == 0)
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          "STOK HABIS",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            /// 🏷️ BRAND
            Text(
              parfum.brand,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),

            /// 🧴 NAMA
            Text(
              parfum.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 4),

            /// 💰 HARGA
            Text(
              "Rp ${formatRupiah(parfum.price)}",
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            /// 📦 STATUS STOK
            Text(
              parfum.stock > 0 ? "Tersedia" : "Habis",
              style: TextStyle(
                color: parfum.stock > 0 ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}