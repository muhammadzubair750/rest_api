import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:rest_api/model/all_product_model.dart';
import 'package:rest_api/model/category_model.dart' hide Product;
import 'package:rest_api/model/delete_product_model.dart';
import 'package:rest_api/model/signup_login_model.dart';
import 'package:rest_api/model/single_product_model.dart';

import '../model/post_model.dart';

class MyApis {
  MyApis._();

  static final MyApis _instance = MyApis._();
  static MyApis get instance => _instance;

  Future<SignupLoginModel> login(String username, password) async {
    try {
      var headers = {
        'Content-Type': 'application/json',
        'Cookie':
            'accessToken=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MSwidXNlcm5hbWUiOiJlbWlseXMiLCJlbWFpbCI6ImVtaWx5LmpvaG5zb25AeC5kdW1teWpzb24uY29tIiwiZmlyc3ROYW1lIjoiRW1pbHkiLCJsYXN0TmFtZSI6IkpvaG5zb24iLCJnZW5kZXIiOiJmZW1hbGUiLCJpbWFnZSI6Imh0dHBzOi8vZHVtbXlqc29uLmNvbS9pY29uL2VtaWx5cy8xMjgiLCJpYXQiOjE3NzAyNjYwNzAsImV4cCI6MTc3MDI2OTY3MH0.8TvEViYzs7dvSlKLPv6Bm1NyNwhFuTyg85ywVN7_SbI; refreshToken=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MSwidXNlcm5hbWUiOiJlbWlseXMiLCJlbWFpbCI6ImVtaWx5LmpvaG5zb25AeC5kdW1teWpzb24uY29tIiwiZmlyc3ROYW1lIjoiRW1pbHkiLCJsYXN0TmFtZSI6IkpvaG5zb24iLCJnZW5kZXIiOiJmZW1hbGUiLCJpbWFnZSI6Imh0dHBzOi8vZHVtbXlqc29uLmNvbS9pY29uL2VtaWx5cy8xMjgiLCJpYXQiOjE3NzAyNjYwNzAsImV4cCI6MTc3Mjg1ODA3MH0.PhtjyE1DAf6bU-uWx49ZeGbGZ7xtHn72clCQVEUY9bQ',
      };
      var request = http.Request(
        'POST',
        Uri.parse('https://dummyjson.com/auth/login'),
      );
      request.body = json.encode({
        "username": "emilys",
        "password": "emilyspass",
      });
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        var data = await response.stream.bytesToString();
        return SignupLoginModel.fromRawJson(data);
      } else {
        print(response.reasonPhrase);
      }
    } catch (e) {
      print('login api $e');
    }
    return SignupLoginModel();
  }

  //>>>>>>>>>>>>>>>>>> GetAllProducts >>>>>>>>>>>>>>>>>>>>>>>>>//
  Future<AllProductsModel> getAllProducts() async {
    var request = http.Request(
      'GET',
      Uri.parse('https://dummyjson.com/products'),
    );
    request.body = '''''';

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      var allp = await response.stream.bytesToString();
      return AllProductsModel.fromRawJson(allp);
    } else {
      print(response.reasonPhrase);
    }
    return AllProductsModel();
  }

  Future<AllProductsModel> searchProducts(String query) async {
    try {
      var request = http.Request(
        'GET',
        Uri.parse('https://dummyjson.com/products/search?q=$query'),
      );

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        var data = await response.stream.bytesToString();
        return AllProductsModel.fromRawJson(data);
      } else {
        print(response.reasonPhrase);
      }
    } catch (e) {
      print("Search Error: $e");
    }

    return AllProductsModel();
  }

  //>>>>>>>>>>>>>>>>>> GetSingleProducts  >>>>>>>>>>>>>>>>>>>>>>>>>//
  Future<SingleProductsModel> getSingleProducts(int id) async {
    var request = http.Request(
      'GET',
      Uri.parse('https://dummyjson.com/products/$id'),
    );
    request.body = '''''';

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      var singlep = await response.stream.bytesToString();
      return SingleProductsModel.fromRawJson(singlep);
    } else {
      print(response.reasonPhrase);
    }
    return SingleProductsModel();
  }

  //>>>>>>>>>>>>>>>>>> DeleteProducts  >>>>>>>>>>>>>>>>>>>>>>>>>//
  Future<DeleteProductsModel> deleteProduct(int id) async {
    var request = http.Request(
      'DELETE',
      Uri.parse('https://dummyjson.com/products/$id'),
    );
    request.body = '''''';

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      var deletp = await response.stream.bytesToString();
      return DeleteProductsModel.fromRawJson(deletp);
    } else {
      print(response.reasonPhrase);
    }
    return DeleteProductsModel();
  }

  //>>>>>>>>>>>>>>>>>> UpdateProducts  >>>>>>>>>>>>>>>>>>>>>>>>>//

  Future<Product?> updateProduct({
    int? id,
    String? title,
    double? price,
    String? description,
    String? thumbnail,
  }) async {
    try {
      var request = http.Request('PUT', Uri.parse('https://dummyjson.com/products/$id'));

      request.headers.addAll({'Content-Type': 'application/json'});

      request.body = json.encode({
        "title": title,
        "price": price,
        if (description != null && description.isNotEmpty) "description": description,
        if (thumbnail != null && thumbnail.isNotEmpty) "thumbnail": thumbnail,
      });

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        final data = await response.stream.bytesToString();
        return Product.fromRawJson(data);
      } else {
        debugPrint("Update failed: ${response.reasonPhrase}");
      }
    } catch (e) {
      debugPrint("Update API error: $e");
    }
    return null;
  }

  //>>>>>>>>>>>>>>>>>> Get Category Products  >>>>>>>>>>>>>>>>>>>>>>>>>//
  Future<CategoryModel> getCategorydata(String category) async {
    try {
      final request = http.Request(
        'GET',
        Uri.parse('https://dummyjson.com/products/category/$category'),
      );
      request.body = '''''';

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        var categorydata = await response.stream.bytesToString();
        return CategoryModel.fromRawJson(categorydata);
      } else {
        print(response.reasonPhrase);
      }
    } catch (e) {
      print('Zubair api data Error $e');
    }
    return CategoryModel();
  }
  //>>>>>>>>>>>>>>>>>> Post Products  >>>>>>>>>>>>>>>>>>>>>>>>>//

  Future<PostModel> postProduct(
    String title,
    String description,
    int price,
    String thumbnail,
    String brand,
    String category,
  ) async {
    try {
      var headers = {
        'Content-Type': 'application/json',
        'Cookie':
            'accessToken=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MSwidXNlcm5hbWUiOiJlbWlseXMiLCJlbWFpbCI6ImVtaWx5LmpvaG5zb25AeC5kdW1teWpzb24uY29tIiwiZmlyc3ROYW1lIjoiRW1pbHkiLCJsYXN0TmFtZSI6IkpvaG5zb24iLCJnZW5kZXIiOiJmZW1hbGUiLCJpbWFnZSI6Imh0dHBzOi8vZHVtbXlqc29uLmNvbS9pY29uL2VtaWx5cy8xMjgiLCJpYXQiOjE3NzA0NzU0MzcsImV4cCI6MTc3MDQ3OTAzN30.MSMdrEVVfS6mKguegyjUL8IUqh1Ky6r2UhSpTTfhCnU; refreshToken=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MSwidXNlcm5hbWUiOiJlbWlseXMiLCJlbWFpbCI6ImVtaWx5LmpvaG5zb25AeC5kdW1teWpzb24uY29tIiwiZmlyc3ROYW1lIjoiRW1pbHkiLCJsYXN0TmFtZSI6IkpvaG5zb24iLCJnZW5kZXIiOiJmZW1hbGUiLCJpbWFnZSI6Imh0dHBzOi8vZHVtbXlqc29uLmNvbS9pY29uL2VtaWx5cy8xMjgiLCJpYXQiOjE3NzA0NzU0MzcsImV4cCI6MTc3MzA2NzQzN30.2fvz_4xPJvlqNtkYXKHyhlNPiksHDoHJZ5DGLJcxX-c',
      };
      var request = http.Request(
        'POST',
        Uri.parse('https://dummyjson.com/products/add'),
      );
      request.body = json.encode({
        "title": title,
        "description": description,
        "price": price,
        "brand": brand,
        "category": category,
        "thumbnail": thumbnail,
      });
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200 || response.statusCode == 201) {
        var postp = await response.stream.bytesToString();

        print("POST RESPONSE 👉 $postp"); // 🔥 DEBUG

        return PostModel.fromRawJson(postp);
      } else {
        print(response.reasonPhrase);
      }
    } catch (e) {
      print('post api error $e');
    }
    return PostModel();
  }


}
