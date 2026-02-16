

import 'dart:convert';

class PostModel {
  int? id;
  String? title;
  int? price;
  String? thumbnail;
  String? description;
  String? brand;
  String? category;

  PostModel({
    this.id,
    this.title,
    this.price,
    this.thumbnail,
    this.description,
    this.brand,
    this.category,
  });

  factory PostModel.fromRawJson(String str) => PostModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PostModel.fromJson(Map<String, dynamic> json) => PostModel(
    id: json["id"],
    title: json["title"],
    price: json["price"],
    thumbnail: json["thumbnail"],
    description: json["description"],
    brand: json["brand"],
    category: json["category"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "price": price,
    "thumbnail": thumbnail,
    "description": description,
    "brand": brand,
    "category": category,
  };
}
