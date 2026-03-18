import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../widgets/parfum_card.dart';

class AllParfumPage extends StatelessWidget {
  const AllParfumPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      /// APP BAR
      appBar: AppBar(
        title: const Text(
          "Semua Parfum",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),

      /// BODY
      body: Padding(
        padding: const EdgeInsets.all(12),

        /// 🔥 GRIDVIEW.EXTENT (WAJIB)
        child: GridView.extent(
          maxCrossAxisExtent: 200,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75,

          children: parfums.map((parfum) {
            return ParfumCard(parfum: parfum);
          }).toList(),
        ),
      ),
    );
  }
}