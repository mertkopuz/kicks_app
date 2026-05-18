import 'package:flutter/material.dart';
import '../models/sneaker_model.dart';

class ProductService {
  final List<Map<String, dynamic>> _rawJsonData = [
    {
      'id': 1,
      'name': 'Air Max Protocol',
      'brand': 'Nexus Edition',
      'price': 4299.0,
      'imageUrl': 'https://images.unsplash.com/photo-1542291026-7eec264c27ff',
      'color': Colors.redAccent,
      'description': 'Geleceğin teknolojisiyle üretilen Air Max Protocol, hafif yapısı ve maksimum zemin tutuşuyla günlük kullanımda üstün konfor sağlar.'
    },
    {
      'id': 2,
      'name': 'Cyber Dunk High',
      'brand': 'Future Flux',
      'price': 5450.0,
      'imageUrl': 'https://images.unsplash.com/photo-1552346154-21d32810aba3',
      'color': Colors.blueAccent,
      'description': 'Sokak modasına yön veren Cyber Dunk High, retro tasarımı modern neon detaylarla buluşturarak tarzını öne çıkarır.'
    },
    {
      'id': 3,
      'name': 'Cloud Runner v4',
      'brand': 'Aero Sport',
      'price': 3800.0,
      'imageUrl': 'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa',
      'color': Colors.greenAccent,
      'description': 'Aero Sport\'un amiral gemisi Cloud Runner v4, bulutların üzerinde yürüyormuş hissi veren özel yastıklama sistemine sahiptir.'
    },
    {
      'id': 4,
      'name': 'Midnight Stealth',
      'brand': 'Dark Core',
      'price': 6100.0,
      'imageUrl': 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a',
      'color': Colors.purpleAccent,
      'description': 'Karanlığın gücünden ilham alan Midnight Stealth, mat dokusu ve dayanıklı dış yüzeyi ile zorlu koşullara meydan okur.'
    },
    {
      'id': 5,
      'name': 'Neon Retro X',
      'brand': 'Nexus Edition',
      'price': 3200.0,
      'imageUrl': 'https://images.unsplash.com/photo-1522669547617-84967777d313',
      'color': Colors.pinkAccent,
      'description': '80\'lerin efsanevi silüetini günümüze taşıyan Neon Retro X, dikkat çekici renk bloklarıyla her kombinin yıldızı olmaya aday.'
    },
    {
      'id': 6,
      'name': 'Desert Walker',
      'brand': 'Future Flux',
      'price': 4150.0,
      'imageUrl': 'https://images.unsplash.com/photo-1505233676147-accd9c73eb1b',
      'color': Colors.orangeAccent,
      'description': 'Doğa yürüyüşleri ve zorlu zeminler için özel tasarlanan Desert Walker, nefes alabilen yapısıyla ayaklarını gün boyu serin tutar.'
    },
     {
      'id': 7,
      'name': 'Ocean Glide',
      'brand': 'Aero Sport',
      'price': 2950.0,
      'imageUrl': 'https://images.unsplash.com/photo-1553808373-92b0bcc3af65',
      'color': Colors.cyanAccent,
      'description': 'Deniz dalgalarının akıcılığından esinlenen Ocean Glide, esnek tabanı sayesinde adımlarına ekstra enerji katar.'
    },
    {
      'id': 8,
      'name': 'Shadow Sprint',
      'brand': 'Dark Core',
      'price': 5200.0,
      'imageUrl': 'https://images.unsplash.com/photo-1492707892479-7bc8d5a4ee93',
      'color': Colors.indigoAccent,
      'description': 'Hız tutkunları için aerodinamik olarak geliştirilen Shadow Sprint, minimum ağırlıkla maksimum performans sunar.'
    },
    {
      'id': 9,
      'name': 'Crimson Boost',
      'brand': 'Nexus Edition',
      'price': 4800.0,
      'imageUrl': 'https://images.unsplash.com/photo-1551714861-82808ec3e8df',
      'color': Colors.deepOrangeAccent,
      'description': 'Enerjik tasarımı ve darbe emici orta tabanıyla Crimson Boost, hem spor salonunda hem de sokakta sınırları zorlar.'
    },
    {
      'id': 10,
      'name': 'Ghost V2',
      'brand': 'Future Flux',
      'price': 6500.0,
      'imageUrl': 'https://images.unsplash.com/photo-1624824148973-4256af8e9b29',
      'color': Colors.grey,
      'description': 'Görünmezlik kadar hafif olan Ghost V2, minimalist çizgileri ve ultra esnek materyaliyle ayağının şeklini kusursuzca alır.'
    },
  ];

  List<Sneaker> getProducts() {
    return _rawJsonData.map((json) {
      var newJson = Map<String, dynamic>.from(json);
      String originalUrl = newJson['imageUrl'];
      newJson['imageUrl'] = "$originalUrl?auto=format&fit=crop&w=400&q=60";
      return Sneaker.fromJson(newJson);
    }).toList();
  }
}