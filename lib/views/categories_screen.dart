import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/product_provider.dart';
import '../widgets/category_card.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.green,
      appBar: AppBar(
        elevation: 0,
        title: const Text("Categories"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(top:20.0),
        child: Container(
          height: size.height,
         decoration: const BoxDecoration(borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30)), color: Colors.white,),
         
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 15.0,vertical: 30.0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemCount: provider.categories.length,
            itemBuilder: (context, index) {
              final category = provider.categories[index];
              
              final productsInCategory = provider.products
                  .where((p) => p.category == category)
                  .toList();
              
              final imageUrl = productsInCategory.isNotEmpty
                  ? productsInCategory.first.image
                  : null;
              
              return Hero(
                tag: category, 
                child: CategoryCard(
                  provider: provider,
                  category: category,
                  size: size,
                  imageUrl: imageUrl,
                 
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
