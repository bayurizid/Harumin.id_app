import 'package:flutter/material.dart';
import '../models/brand_model.dart';
import '../pages/parfum_list_page.dart';

class BrandCard extends StatelessWidget {
  final Brand brand;

  const BrandCard({super.key, required this.brand});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        /// NAVIGASI KE PARFUM LIST
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ParfumListPage(
              brandName: brand.name,
            ),
          ),
        );
      },

      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// LOGO
            Expanded(
              child: Image.asset(
                brand.logo,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 8),

            /// NAMA BRAND
            Text(
              brand.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}