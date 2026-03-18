import 'package:flutter/material.dart';
import '../models/parfum_model.dart';
import '../data/dummy_data.dart';
import '../widgets/parfum_card.dart';

class ParfumListPage extends StatelessWidget {
  final String brandName;

  const ParfumListPage({super.key, required this.brandName});

  @override
  Widget build(BuildContext context) {
    /// FILTER PARFUM BERDASARKAN BRAND
    final List<Parfum> filteredParfums =
        parfums.where((p) => p.brand == brandName).toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],

      /// APP BAR
      appBar: AppBar(
        title: Text(
          brandName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),

      /// BODY
      body: Padding(
        padding: const EdgeInsets.all(12),

        /// 🔥 GRIDVIEW.BUILDER (WAJIB)
        child: GridView.builder(
          itemCount: filteredParfums.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final parfum = filteredParfums[index];
            return ParfumCard(parfum: parfum);
          },
        ),
      ),
    );
  }
}