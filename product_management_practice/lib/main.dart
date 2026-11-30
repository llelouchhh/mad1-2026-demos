import 'package:flutter/material.dart';
import 'package:product_management_practice/screens/product_management_screen.dart';

void main(){
  runApp(ProductManagementApp());
}

class ProductManagementApp extends StatelessWidget {
  const ProductManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ProductManagementScreen(),
    );
  }
}