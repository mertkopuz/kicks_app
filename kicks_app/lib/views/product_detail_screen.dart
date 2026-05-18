import 'package:flutter/material.dart';
import '../models/sneaker_model.dart';

class ProductDetailScreen extends StatelessWidget {
  final Sneaker sneaker;
  const ProductDetailScreen({super.key, required this.sneaker});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Üst barın fotoğrafın üzerine taşması için transparan yaptık
      extendBodyBehindAppBar: true, 
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: sneaker.color.withOpacity(0.1),
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(50)),
                // İŞTE ÇÖZÜM: Detay sayfasına da gerçek fotoğrafı entegre ettik
                image: DecorationImage(
                  image: NetworkImage(sneaker.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sneaker.brand.toUpperCase(), 
                  style: const TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.w900, letterSpacing: 2)
                ),
                const SizedBox(height: 10),
                Text(sneaker.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
                const SizedBox(height: 16),
                
                // BURAYI GÜNCELLEDİK: Artık ürünün kendi açıklaması gelecek
                Text(
                  sneaker.description, 
                  style: const TextStyle(color: Colors.grey, height: 1.5, fontSize: 13),
                ),
                
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("FİYAT", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 11)),
                        Text("${sneaker.price.toInt()} TL", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                      ],
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      onPressed: () {
                        Navigator.pop(context); // Gün 3: Önceki sayfaya güvenli dönüş
                      },
                      child: const Text("LİSTEYE DÖN", style: TextStyle(fontWeight: FontWeight.w900)),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}