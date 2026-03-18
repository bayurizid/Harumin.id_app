import 'package:flutter/material.dart';
import '../models/parfum_model.dart';

class DetailPage extends StatelessWidget {
  final Parfum parfum;

  const DetailPage({super.key, required this.parfum});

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

  void _showSuccess(BuildContext context) {
    final overlay = Overlay.of(context);

    final overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: 80,
        left: 20,
        right: 20,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: const [
                Icon(Icons.check_circle, color: Colors.white),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Produk berhasil ditambahkan",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    overlay.insert(overlayEntry);

    Future.delayed(const Duration(seconds: 2), () {
      overlayEntry.remove();
    });
  }

  void _showCheckoutPopup(BuildContext context) {
    int qty = 1;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            int total = parfum.price * qty;

            return Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min, // 🔥 FIX OVERFLOW
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const Center(
                    child: Text(
                      "Checkout Produk",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Image.asset(parfum.image, width: 50),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            parfum.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text("Variant: 50ml"),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Text(
                    "Harga: Rp ${formatRupiah(parfum.price)}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Jumlah"),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              if (qty > 1) setState(() => qty--);
                            },
                            icon: const Icon(Icons.remove),
                          ),
                          Text("$qty"),
                          IconButton(
                            onPressed: () {
                              setState(() => qty++);
                            },
                            icon: const Icon(Icons.add),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "Rp ${formatRupiah(total)}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Padding(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewPadding.bottom,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding:
                              const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                          _showSuccess(context);
                        },
                        icon: const Icon(Icons.shopping_cart),
                        label: const Text("Tambah ke Keranjang"),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Image.asset(
                      parfum.image,
                      height: 280,
                      fit: BoxFit.contain,
                    ),

                    const SizedBox(height: 12),

                    Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            parfum.brand,
                            style:
                                const TextStyle(color: Colors.blue),
                          ),
                          Text(
                            parfum.name,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            "Rp ${formatRupiah(parfum.price)}",
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 12),

                          const Text(
                            "BPOM Certified No. NA18250611825",
                            style:
                                TextStyle(color: Colors.grey),
                          ),

                          const SizedBox(height: 16),

                          const Text("Size"),
                          const SizedBox(height: 6),

                          Container(
                            padding:
                                const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 10),
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: Colors.blue),
                              borderRadius:
                                  BorderRadius.circular(10),
                            ),
                            child: const Text("50ml"),
                          ),

                          const SizedBox(height: 20),

                          const Text(
                            "Deskripsi Produk",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            "Parfum premium dengan aroma elegan dan tahan lama.",
                          ),

                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Container(
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                16 + MediaQuery.of(context).viewPadding.bottom,
              ),
              color: Colors.white,
              child: ElevatedButton.icon(
                onPressed: parfum.stock == 0
                    ? null
                    : () {
                        _showCheckoutPopup(context);
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      parfum.stock == 0
                          ? Colors.grey
                          : Colors.blue,
                  foregroundColor: Colors.white,
                  minimumSize:
                      const Size(double.infinity, 55),
                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(30),
                  ),
                ),
                icon: const Icon(Icons.shopping_cart),
                label: Text(
                  parfum.stock == 0
                      ? "Stok Habis"
                      : "Tambah ke Keranjang",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}