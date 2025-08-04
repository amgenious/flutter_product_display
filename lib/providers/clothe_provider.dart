// ignore_for_file: depend_on_referenced_packages

import 'package:clothes/models/clothes.dart';
import 'package:flutter/material.dart';
import  'package:http/http.dart' as http;
import 'dart:convert';

class ClotheProvider with ChangeNotifier{
  List<Clothe> _clothe = [];
  bool _isLoading = false;
  String? _error;

  List<Clothe> get clothe => _clothe;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchClothes() async {
    // _isLoading = true;
    try{
      final response = await http.get(Uri.parse("https://dummyjson.com/products"));
      if(response.statusCode == 200){
      final data = json.decode(response.body);
      final List products = data['products']; 
      _clothe = products.map((json) => Clothe.fromJson(json)).toList();
      notifyListeners();
        //  _isLoading = false;
      }else{
        _error = "Failed to load clothe";
      }
    }catch(e){
      // ignore: avoid_print
      print(e);
    }finally{
      _isLoading = false;
    }
    
  }
}