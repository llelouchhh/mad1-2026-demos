import 'package:flutter/material.dart';
import 'package:product_management_practice/helper/dbhelper.dart';
import 'package:product_management_practice/models/product.dart';

class AddEditProductScreen extends StatefulWidget {
  const AddEditProductScreen({super.key});

  @override
  State<AddEditProductScreen> createState() => _AddEditProductScreenState();
}

class _AddEditProductScreenState extends State<AddEditProductScreen> {
  var nameCtrl = TextEditingController();

  var priceCtrl = TextEditingController();

  var descCtrl = TextEditingController();

  void insertProduct(){
    Product product = Product.withoutId(name: nameCtrl.text, price: double.parse(priceCtrl.text) ,description: descCtrl.text);
    DbHelper.insertProduct(product);
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add/Edit Product'),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            onPressed: (){
              insertProduct();
            }, 
            icon: Icon(Icons.save)
          )
        ],
      ),
      body: ListView(
        children: [
          TextField(
            controller: nameCtrl,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text('name')
            ),
          ),
          TextField(
            controller: priceCtrl,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text('price')
            ),
            keyboardType: .number,
          ),
          TextField(
            controller: descCtrl,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text('description')
            ),
          ),
        ],
      ),
    );
  }
}