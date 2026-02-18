import 'package:flutter/material.dart';

void main() => runApp(const NFApp());

class NFApp extends StatelessWidget {
  const NFApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const NFProductsPage(),
    );
  }
}

class NFProductsPage extends StatelessWidget {
  const NFProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  _buildCategoriesSection(), // Aquí aplicamos el Wrap para evitar el error
                  const Divider(thickness: 1, height: 1),
                  _buildFilterSection(),
                  const Divider(thickness: 1, height: 1),
                ],
              ),
            ),
            
            SliverPadding(
              padding: const EdgeInsets.all(16.0),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,          
                  mainAxisSpacing: 20,       
                  crossAxisSpacing: 16,      
                  childAspectRatio: 0.65,    
                ),
                delegate: SliverChildListDelegate([
                  const _ProductCard(
                    imageUrl: 'https://raw.githubusercontent.com/damian56667/IAMoviles-Act-10/refs/heads/main/i1.webp',
                    gender: 'Unisex',
                    price: '2,990',
                    discount: '-7%',
                    originalPrice: '3,200',
                    name: 'Cedrat Boise',
                    brand: 'Mancera',
                  ),
                  const _ProductCard(
                    imageUrl: 'https://raw.githubusercontent.com/damian56667/IAMoviles-Act-10/refs/heads/main/m2.jpg',
                    gender: 'Unisex',
                    price: '7,770',
                    name: 'Santal 33',
                    brand: 'Le Labo',
                  ),
                  const _ProductCard(
                    imageUrl: 'https://raw.githubusercontent.com/damian56667/IAMoviles-Act-10/refs/heads/main/m3.webp',
                    gender: 'Unisex',
                    price: '4,500', 
                    name: 'Erba Pura',
                    brand: 'Xerjoff',
                  ),
                  const _ProductCard(
                    imageUrl: 'https://raw.githubusercontent.com/damian56667/IAMoviles-Act-10/refs/heads/main/m4.webp',
                    gender: 'Caballeros',
                    price: '9,213',
                    discount: '-12%',
                    originalPrice: '10,500',
                    name: 'Layton',
                    brand: 'Parfums de Marly',
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      color: const Color(0xFFFFE600),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(8)),
            child: const Center(child: Text('NF', style: TextStyle(color: Color(0xFFFFE600), fontWeight: FontWeight.bold))),
          ),
          const SizedBox(width: 12),
          const Text('NUESTRAS FRAGANCIAS', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
          const Spacer(),
          const Icon(Icons.shopping_cart_outlined),
          const SizedBox(width: 10),
          const Icon(Icons.menu),
        ],
      ),
    );
  }

  // --- SECCIÓN DE CATEGORÍAS CORREGIDA CON WRAP ---
  Widget _buildCategoriesSection() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Wrap(
        spacing: 20.0, // Espacio horizontal entre los textos
        runSpacing: 10.0, // Espacio vertical si el texto salta a la siguiente línea
        children: [
          Text('Perfumeria Nicho', 
            style: TextStyle(color: Colors.brown.shade400, fontSize: 16, fontWeight: FontWeight.w500)),
          const Text('Caballeros', 
            style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w500)),
          const Text('Damas', 
            style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w500)),
          const Text('Perfumes Arabes', 
            style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w500)),
          const Text('Stella Dustin', 
            style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w500)),
          const Text('Decants y Sets', 
            style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w500)),
          const Text('Mayoreo', 
            style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildFilterSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          const Text('Filtrar', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(width: 10),
          Chip(
            label: const Text('Perfumería Nicho', style: TextStyle(fontSize: 12)),
            onDeleted: () {},
            deleteIcon: const Icon(Icons.close, size: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            backgroundColor: Colors.grey.shade100,
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final String imageUrl;
  final String gender;
  final String price;
  final String? discount;
  final String? originalPrice;
  final String name;
  final String brand;

  const _ProductCard({
    required this.imageUrl,
    required this.gender,
    required this.price,
    this.discount,
    this.originalPrice,
    required this.name,
    required this.brand,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: NetworkImage(imageUrl),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                if (discount != null)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(4)),
                      child: Text(discount!, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(gender.toUpperCase(), style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), overflow: TextOverflow.ellipsis),
        Text(brand, style: const TextStyle(fontSize: 12, color: Colors.black54)),
        const SizedBox(height: 4),
        Text('MXN \$$price', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14, color: Colors.black)),
        if (originalPrice != null)
          Text('MXN \$$originalPrice', 
            style: const TextStyle(color: Colors.grey, decoration: TextDecoration.lineThrough, fontSize: 11)),
      ],
    );
  }
}