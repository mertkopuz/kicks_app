import 'package:flutter/material.dart';
import '../models/sneaker_model.dart';

class CartScreen extends StatelessWidget {
  final List<Sneaker> cartItems;
  final VoidCallback onClearCart;

  const CartScreen({super.key, required this.cartItems, required this.onClearCart});

  @override
  Widget build(BuildContext context) {
    // Toplam fiyatı hesapla
    double totalPrice = cartItems.fold(0, (sum, item) => sum + item.price);

    return Scaffold(
      appBar: AppBar(
        title: const Text('SEPETİM', style: TextStyle(fontWeight: FontWeight.w900)),
        backgroundColor: Colors.transparent,
      ),
      body: cartItems.isEmpty
          ? const Center(
              child: Text("Sepetiniz şu an boş.", style: TextStyle(color: Colors.grey, fontSize: 16)),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: item.color.withOpacity(0.2),
                          // Gerçek fotoğrafı gösteriyoruz (Eğer yüklendiyse)
                          backgroundImage: NetworkImage(item.imageUrl),
                          onBackgroundImageError: (exception, stackTrace) {}, // Hata alırsak diye
                          child: Icon(Icons.directions_run, color: item.color, size: 20), // Fallback ikon
                        ),
                        title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(item.brand, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        trailing: Text('${item.price.toInt()} TL', style: const TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold)),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    color: Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("TOPLAM", style: TextStyle(color: Colors.grey, fontSize: 12)),
                          Text("${totalPrice.toInt()} TL", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                        ],
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.tealAccent,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        onPressed: () {
                          // Satın alım simülasyonu
                          onClearCart(); // Sepeti boşalt fonksiyonunu çağır
                          Navigator.pop(context); // Listeye dön
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Sipariş başarıyla oluşturuldu!'), backgroundColor: Colors.teal),
                          );
                        },
                        child: const Text("SİPARİŞ VER", style: TextStyle(fontWeight: FontWeight.w900)),
                      )
                    ],
                  ),
                )
              ],
            ),
    );
  }
}