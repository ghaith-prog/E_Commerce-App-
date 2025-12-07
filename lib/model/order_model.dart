import 'package:ecommerce_application_/model/cart_product_model.dart';

class OrderModel {
  String? userId, dateTime;
  Address? address;
  List<CartProductModel>? products;
  OrderModel({
    this.userId,
    this.dateTime,
    this.address,
    this.products,
  });
  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      userId: json['userId'] as String?,
      dateTime: json['dateTime'] as String?,
      address:
          json['address'] != null ? Address.fromJson(json['address']) as Address: null,
      products: json['products'] != null
          ? (json['products'] as List)
              .map((item) => CartProductModel.fromJson(item))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': this.userId,
      'dateTime': this.dateTime,
      'address': this.address,
      'products': this.products,
    } as Map<String, dynamic>;
  }
}

class Address {
  String? street1, street2, city, state, country;
  Address({
    this.street1,
    this.street2,
    this.city,
    this.state,
    this.country,
  });
  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      street1: json['street1'],
      street2: json['street2'],
      city: json['city'],
      state: json['state'],
      country: json['country'],
    );
  }
}
