import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../widgets/brand_card.dart';
import '../widgets/parfum_card.dart';
import 'brand_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: SafeArea(
        child: Column(
          children: [
            /// 🔥 HEADER (TIDAK IKUT SCROLL)
            _buildHeader(),

            /// 🔥 CONTENT SCROLL
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).padding.bottom + 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBanner(),

                    /// BRAND
                    _buildTitleWithAction(
                      context,
                      "Brand Pilihan",
                      const BrandPage(),
                    ),
                    _buildBrand(),

                    /// HOT ITEM
                    _title("Hot Item"),
                    _buildHotItem(),

                    /// TERLARIS
                    _title("Parfum Terlaris"),
                    _buildTerlaris(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= HEADER =================
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          const Text(
            "Harumin.id",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: "Cari parfum...",
                  border: InputBorder.none,
                  icon: Icon(Icons.search),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Icon(Icons.shopping_cart_outlined),
        ],
      ),
    );
  }

  /// ================= BANNER =================
  Widget _buildBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Image.asset(
          "assets/images/brands/banner5.png",
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  /// ================= TITLE =================
  Widget _title(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  /// ================= TITLE ACTION =================
  Widget _buildTitleWithAction(
    BuildContext context,
    String title,
    Widget page,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => page),
              );
            },
            child: const Text(
              "Lihat Semua",
              style: TextStyle(
                color: Colors.blue,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ================= BRAND =================
  Widget _buildBrand() {
    final selectedBrands = brands.take(3).toList();

    return SizedBox(
      height: 185,
      child: GridView.custom(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 14),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          mainAxisSpacing: 12,
          mainAxisExtent: 120,
        ),
        childrenDelegate: SliverChildBuilderDelegate(
          (context, index) {
            final brand = selectedBrands[index];
            return BrandCard(brand: brand);
          },
          childCount: selectedBrands.length,
        ),
      ),
    );
  }

  /// ================= HOT ITEM =================
  Widget _buildHotItem() {
    final hotItems = parfums.take(4).toList();

    return SizedBox(
      height: 230,
      child: GridView.custom(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          mainAxisSpacing: 12,
          mainAxisExtent: 150,
        ),
        childrenDelegate: SliverChildBuilderDelegate(
          (context, index) {
            final parfum = hotItems[index];
            return ParfumCard(parfum: parfum);
          },
          childCount: hotItems.length,
        ),
      ),
    );
  }

  /// ================= TERLARIS =================
  Widget _buildTerlaris() {
    final bestSeller = parfums.reversed.take(4).toList();

    return SizedBox(
      height: 230,
      child: GridView.custom(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          mainAxisSpacing: 12,
          mainAxisExtent: 150,
        ),
        childrenDelegate: SliverChildBuilderDelegate(
          (context, index) {
            final parfum = bestSeller[index];
            return ParfumCard(parfum: parfum);
          },
          childCount: bestSeller.length,
        ),
      ),
    );
  }
}