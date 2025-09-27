import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../viewmodel/product_provider.dart';
import '../views/category_product_screen.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.provider,
    required this.category,
    required this.size,
    required this.imageUrl,
  });

  final ProductProvider provider;
  final String category;
  final Size size;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final bool isSelected = provider.selectedCategory == category;

    return SizedBox(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: () { provider.setCategory(category);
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
        ); },
      transitionDuration: const Duration(milliseconds: 400),
    ));
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: size.width * 0.25,
                height: size.height * 0.12,
                decoration: BoxDecoration(
                  color:  Colors.blue[50],
                  borderRadius: BorderRadius.circular(10),
                  
                ),
                child: imageUrl != null
                    ? Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 15.0),
                        child: CachedNetworkImage(
                          imageUrl: imageUrl!,
                          fit: BoxFit.contain,
                          placeholder: (context, url) => const Center(
                            child: CupertinoActivityIndicator(),
                          ),
                          errorWidget: (context, url, error) => Image.asset(
                            'assets/images/cycle.png',
                            height: 40,
                          ),
                        ),
                      )
                    : Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 15.0),
                        child: Image.asset(
                          'assets/images/cycle.png',
                          height: 40,
                        ),
                      ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            category,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? Colors.green : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
