import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/parfum_model.dart';
import '../widgets/parfum_card.dart';

class KategoriPage extends StatefulWidget {
  const KategoriPage({super.key});

  @override
  State<KategoriPage> createState() => _KategoriPageState();
}

class _KategoriPageState extends State<KategoriPage> {
  List<Parfum> displayedParfums = List.from(parfums);
  String selectedSort = "Terbaru";
  List<String> selectedBrands = [];

  void sortData(String type) {
    setState(() {
      selectedSort = type;

      // Ambil base data: kalau ada filter brand aktif, pakai yang terfilter
      List<Parfum> base = selectedBrands.isEmpty
          ? List.from(parfums)
          : parfums.where((p) => selectedBrands.contains(p.brand)).toList();

      if (type == "Harga Terendah") {
        base.sort((a, b) => a.price.compareTo(b.price));
      } else if (type == "Harga Tertinggi") {
        base.sort((a, b) => b.price.compareTo(a.price));
      }
      // "Terbaru" tidak perlu sort, urutan asli dari base sudah benar

      displayedParfums = base;
    });
  }

  void applyFilter(List<String> brandsSelected) {
    setState(() {
      selectedBrands = brandsSelected;
      if (selectedBrands.isEmpty) {
        displayedParfums = List.from(parfums);
      } else {
        displayedParfums = parfums.where((p) => selectedBrands.contains(p.brand)).toList();
      }
    });
  }

  void resetFilter() {
    setState(() {
      selectedBrands.clear();
      displayedParfums = List.from(parfums);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              child: Row(
                children: [
                  Expanded(child: _buttonSort()),
                  const SizedBox(width: 10),
                  Expanded(child: _buttonFilter()),
                  const SizedBox(width: 10),
                  if (selectedBrands.isNotEmpty)
                    GestureDetector(
                      onTap: resetFilter,
                      child: const Text("Reset", style: TextStyle(color: Colors.blue)),
                    ),
                ],
              ),
            ),
            Expanded(
              child: GridView.custom(
                padding: EdgeInsets.fromLTRB(12, 12, 12, MediaQuery.of(context).padding.bottom + 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                childrenDelegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final parfum = displayedParfums[index];
                    return ParfumCard(parfum: parfum);
                  },
                  childCount: displayedParfums.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          const Text("Harumin.id", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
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

  Widget _buttonSort() {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          builder: (_) {
            return SafeArea(
              child: Padding(
                padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewPadding.bottom + 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(title: const Text("Terbaru"), onTap: () { sortData("Terbaru"); Navigator.pop(context); }),
                    ListTile(title: const Text("Harga Terendah"), onTap: () { sortData("Harga Terendah"); Navigator.pop(context); }),
                    ListTile(title: const Text("Harga Tertinggi"), onTap: () { sortData("Harga Tertinggi"); Navigator.pop(context); }),
                  ],
                ),
              ),
            );
          },
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
        child: const Center(child: Text("Urutkan")),
      ),
    );
  }

  Widget _buttonFilter() {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (_) => _filterSheet(),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
        child: const Center(child: Text("Filter")),
      ),
    );
  }

  Widget _filterSheet() {
    List<String> tempSelected = List.from(selectedBrands);

    return StatefulBuilder(
      builder: (context, setStateModal) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewPadding.bottom + 10),
            child: Container(
              padding: const EdgeInsets.all(16),
              height: 400,
              child: Column(
                children: [
                  const Text("Filter by Brand", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),

                  // Diganti dari ListView menjadi GridView.count (crossAxisCount: 1)
                  // Tampilan tetap sama seperti list vertikal
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 1,
                      childAspectRatio: 7.0,
                      children: brands.map((brand) {
                        return CheckboxListTile(
                          title: Text(brand.name),
                          value: tempSelected.contains(brand.name),
                          onChanged: (value) {
                            setStateModal(() {
                              if (value!) {
                                tempSelected.add(brand.name);
                              } else {
                                tempSelected.remove(brand.name);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      applyFilter(tempSelected);
                      Navigator.pop(context);
                    },
                    child: const Text("Apply"),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}