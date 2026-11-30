import 'package:flutter/material.dart';
import 'package:product_management_practice/helper/dbhelper.dart';
import 'package:product_management_practice/screens/add_edit_product_screen.dart';

class ProductManagementScreen extends StatefulWidget {
  const ProductManagementScreen({super.key});

  @override
  State<ProductManagementScreen> createState() => _ProductManagementScreenState();
}

class _ProductManagementScreenState extends State<ProductManagementScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product Management'),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            onPressed: () async{
              var result = await Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => AddEditProductScreen())
              );
              if(result == true){
                setState(() {});
              }
            }, 
            icon: Icon(Icons.add)
          )
        ],
      ),
      body: FutureBuilder(
        future: DbHelper.queryProductsRaw(), 
        builder: (_, snapshot){
          if(snapshot.connectionState == .waiting) {
            return Center(child: CircularProgressIndicator(),);
          }
          if(snapshot.data == null){
            return Center(child: Text('No product found.'),);
          }

          var productList = snapshot.data!;
          return ListView.builder(
            itemCount: productList.length,
            itemBuilder: (_, index){
              var product = productList[index];
              return Card(
                child: ListTile(
                  title: Text(product[DbHelper.prodColName]) ,
                  subtitle: Text(product[DbHelper.prodColPrice].toString()),
                  trailing: IconButton(
                    onPressed: (){
                      DbHelper.deleteProduct(product[DbHelper.prodColId]);
                      setState(() {
                        
                      });
                    }, 
                    icon: Icon(Icons.delete)
                  ),
                ),
              );
            }
          );
        }
      ),
    );
  }
}