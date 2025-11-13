class CategoryModel {
  String? name;
  String? imageUrl; // URL Supabase

  CategoryModel({this.name, this.imageUrl});

  // Conversion depuis Firestore
  CategoryModel.fromJson(Map<dynamic, dynamic> json) {
    if (json == null) {
      return;
    }
    name= json['Name'] ?? '';
    imageUrl=json['image'] ?? '';
  }

  // Conversion vers Firestore
  Map<dynamic, dynamic> toJson() {
    return {'Name': name, 'image': imageUrl};
  }
}
