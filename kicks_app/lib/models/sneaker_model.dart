import 'package:flutter/material.dart';

class Sneaker {
  final int id;
  final String name;
  final String brand;
  final double price;
  final String imageUrl;
  final Color color;
  final String description; 

  Sneaker({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.imageUrl,
    required this.color,
    required this.description, 
  });

  factory Sneaker.fromJson(Map<String, dynamic> json) {
    return Sneaker(
      id: json['id'] as int,
      name: json['name'] as String,
      brand: json['brand'] as String,
      price: (json['price'] as num).toDouble(),
      imageUrl: json['imageUrl'] as String,
      color: json['color'] as Color,
      description: json['description'] ?? 'Ürün açıklaması bulunmuyor.', 
    );
  }
}