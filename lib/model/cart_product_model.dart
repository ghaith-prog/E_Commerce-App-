class CartProductModel {
  String? name, imageUrl, price, productId; 
  int? quantity;
  CartProductModel({
    this.name,
    this.imageUrl,
    this.quantity,
    this.price,
    this.productId,
  });
  CartProductModel.fromJson(Map<dynamic, dynamic> json) {
    name = json['name'];
    imageUrl = json['image'];
    price = json['price'];
    quantity = json['quantity'];
    productId = json['productId'];
  }
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'image': imageUrl,
      'price': price,
      'quantity': quantity,
      'productId': productId,
    };
  }
}