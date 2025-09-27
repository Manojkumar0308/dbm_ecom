import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/product_provider.dart';
import '../widgets/product_card.dart';

class CategoryProductScreen extends StatelessWidget {
  final String category;
  const CategoryProductScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);
   
final size = MediaQuery.of(context).size;
    
    final productsInCategory = category == 'All'
        ? provider.products
        : provider.products.where((p) => p.category == category).toList();

    return Scaffold(
      backgroundColor: Colors.green,
      appBar: AppBar(
        elevation: 0,
        title: Text(category),
        centerTitle: true,
      ),
      body: Padding(
         padding: const EdgeInsets.only(top:20.0),
        child: Container(
          height: size.height,
            decoration: const BoxDecoration(borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30)), color: Colors.white,),
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 15.0,vertical: 30.0),
            itemCount: productsInCategory.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.65,
            ),
            itemBuilder: (context, index) {
              final product = productsInCategory[index];
              return ProductCardWidget(product: product);
            },
          ),
        ),
      ),
    );
  }
}
