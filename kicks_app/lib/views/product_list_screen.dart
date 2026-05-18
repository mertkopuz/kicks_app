import 'package:flutter/material.dart';
import '../models/sneaker_model.dart';
import '../services/product_service.dart';
import 'product_detail_screen.dart';
import 'cart_screen.dart'; // Sepet sayfasını ekledik!

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final ProductService _productService = ProductService();
  List<Sneaker> allProducts = [];
  List<Sneaker> displayedProducts = [];
  
  // Sadece sayı yerine, artık gerçekten sepete eklenen ürünleri tutuyoruz!
  List<Sneaker> cartItems = []; 

  @override
  void initState() {
    super.initState();
    allProducts = _productService.getProducts();
    displayedProducts = allProducts;
  }

  void filterProducts(String query) {
    setState(() {
      if (query.isEmpty) {
        displayedProducts = allProducts;
      } else {
        displayedProducts = allProducts
            .where((product) => product.name.toLowerCase().contains(query.toLowerCase()) || 
                                product.brand.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  // Sepeti temizleme fonksiyonu (Satın alımdan sonra çalışır)
  void clearCart() {
    setState(() {
      cartItems.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KICKS KATALOG', style: TextStyle(fontWeight: FontWeight.w900, fontStyle: FontStyle.italic)),
        backgroundColor: Colors.transparent,
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                // SEPET İKONUNA TIKLAMA OLAYI BURADA
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CartScreen(
                        cartItems: cartItems, 
                        onClearCart: clearCart,
                      )
                    ),
                  );
                }, 
                icon: const Icon(Icons.shopping_bag_outlined)
              ),
              if (cartItems.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: CircleAvatar(
                    radius: 8,
                    backgroundColor: Colors.tealAccent,
                    child: Text(cartItems.length.toString(), style: const TextStyle(fontSize: 10, color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                )
            ],
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          const BannerWidget(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (value) => filterProducts(value),
              decoration: InputDecoration(
                hintText: 'Model veya marka ara...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: const Color(0xFF1E1E1E),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.72,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: displayedProducts.length,
                itemBuilder: (context, index) {
                  final sneaker = displayedProducts[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ProductDetailScreen(sneaker: sneaker)),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1E1E),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: sneaker.color.withOpacity(0.1),
                                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                                // FOTOĞRAFI EKRANDA GÖSTERİYORUZ
                                image: DecorationImage(
                                  image: NetworkImage(sneaker.imageUrl),
                                  fit: BoxFit.cover,
                                  opacity: 0.8, // Çok parlamasın, arkaplan rengiyle karışsın
                                )
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(sneaker.brand, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                                Text(sneaker.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
                                const SizedBox(height: 4),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('${sneaker.price.toInt()} TL', style: const TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.w900, fontSize: 13)),
                                    IconButton(
                                      icon: const Icon(Icons.add_box, color: Colors.white, size: 20),
                                      onPressed: () {
                                        // ARTIK SADECE SAYI DEĞİL, ÜRÜNÜ SEPETE EKLİYORUZ
                                        setState(() {
                                          cartItems.add(sneaker);
                                        });
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text('${sneaker.name} sepete eklendi!'), duration: const Duration(milliseconds: 500)),
                                        );
                                      },
                                    )
                                  ],
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BannerWidget extends StatelessWidget {
  const BannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Container(
        width: double.infinity,
        height: 120,
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Colors.black, Color(0xFF1E1E1E)]),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white10),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Icon(Icons.bolt, size: 48, color: Colors.tealAccent),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("YENİ SEZON GELECEKTE", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 1)),
                Text("%20 Stajyer İndirimi Aktivasyonu", style: TextStyle(color: Colors.grey, fontSize: 11)),
              ],
            )
          ],
        ),
      ),
    );
  }
}