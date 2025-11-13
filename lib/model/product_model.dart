import 'dart:ui';

import 'package:ecommerce_application_/Helper/extension.dart';

class ProductModel {
  String? productId, name, imageUrl, description, size, price;
  Color?  color;
  ProductModel({
    this.name,
    this.imageUrl,
    this.description,
    this.color,
    this.size,
    this.price,
    this.productId,
  });
  ProductModel.fromJson(Map<dynamic, dynamic> json) {
    name = json['name'];
    imageUrl = json['image'];
    description = json['description'];
    color = json['couleur'] != null ? HexColor.fromHex(json['couleur']) : null;
    size = json['size'];
    price = json['price'];
    productId = json['productId'];
  }
  Map<String, Object?> toJson() {
    return {
      'name': name,
      'image': imageUrl,
      'description': description,
      'couleur': color,
      'size': size,
      'price': price,
      'productId': productId,
    };
  }
}
