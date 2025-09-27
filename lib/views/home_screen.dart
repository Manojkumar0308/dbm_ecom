import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/product_provider.dart';
import '../widgets/category_card.dart';
import '../widgets/offer_image.dart';
import '../widgets/popular_items.dart';
import 'categories_screen.dart';
import 'category_product_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductProvider>(context, listen: false).loadProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);
final size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
       
        body: provider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
              child: Column(
                  children: [
                   Container(
                    color: Colors.green,
                     child: Padding(
                       padding: const EdgeInsets.all(15.0),
                       child: Column(
                         children: [
                           Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children:  const [
                                  Text("Hey 👋",
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 14),),
                                  SizedBox(height: 5),
                                  Text("Lets search your grocery food.",
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 14),),
                                 
                                ],
                              ),
                              const CircleAvatar(
                              
                                radius: 25,child: Icon(Icons.person),
                              ),
                            ],
                                       ),
            
                                        const SizedBox(height: 15,),
                                      Container(
                                       
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const TextField(
                     textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(
                  
                  hintText: "Search your daily grocery food...",
                  hintStyle: TextStyle(
                    fontSize: 14,       
                    color: Colors.grey, 
                  ),
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 8), ),
                  ),
                ),        
                         ],
                       ),
                     ),
                   ),
                  Card(
                  margin: const EdgeInsets.all(12),
                  shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                  child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min, 
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    
                      Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Categories",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                        Navigator.of(context).push(PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
              const CategoryScreen(), 
                    transitionsBuilder: (context, animation, secondaryAnimation, child) {
                      final tween =
                Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut));
                      return SlideTransition(
              position: animation.drive(tween),
              child: child,
                      );
                    },
                    transitionDuration: const Duration(milliseconds: 300),
                  ));
                
                  },
                  child: const Text("See All"),
                ),
              ],
                      ),
                
                      const SizedBox(height: 8),
                
                    
                      SizedBox(
              height: MediaQuery.of(context).size.height*0.18,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: provider.categories.length,
                itemBuilder: (context, index) {
                  final category = provider.categories[index];
                
                  final productsInCategory = provider.products
                      .where((p) => p.category == category)
                      .toList();
                
                  final imageUrl = productsInCategory.isNotEmpty
                      ? productsInCategory.first.image
                      : null;
                
                  return InkWell(
                    onTap: () {
                       Navigator.of(context).push(PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
               CategoryProductScreen(category: category,), 
                    transitionsBuilder: (context, animation, secondaryAnimation, child) {
                      final tween =
                Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut));
                      return SlideTransition(
              position: animation.drive(tween),
              child: child,
                      );
                    },
                    transitionDuration: const Duration(milliseconds: 400),
                  ));
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 5.0),
                      child: CategoryCard(
                        
                        provider: provider, category: category, size: size, imageUrl: imageUrl),
                    ),
                  );
                },
              ),
                      ),
                    ],
                  ),
                  ),
                ),

              const  SizedBox(height:10),
                OffersImages(),
                   const  SizedBox(height:10),
                   PopularItems(),
                
                  ],
                ),
            ),
      ),
    );
  }
}

