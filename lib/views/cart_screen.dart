import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodel/cart_provider.dart';


class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.green,
      appBar: AppBar(title: const Text("Cart"),centerTitle: true,elevation: 0,),
      body: cart.items.isEmpty
          ? Container(
            height: size.height,
            color: Colors.white,
            child: const Center(child: Text("Cart is empty")))
          : Padding(
            padding: const EdgeInsets.only(top:20.0),
            child: Container(
                height: size.height,
                   decoration: const BoxDecoration(borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30)), color: Colors.white,),
                   
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: ListView(
                    children: cart.items.entries.map((entry) {
                      final product = entry.key;
                      final qty = entry.value;
                       final totalProductPrice = product.price * qty;
                      return ListTile(
                        leading: Container(
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),color: Colors.blue[50]),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal:15.0,vertical: 10),
                            child: CachedNetworkImage(imageUrl:product.image,width:35, height: 50),
                          )),
                        title: Text(product.title,maxLines: 2,style:const TextStyle(overflow: TextOverflow.ellipsis,fontSize: 12),),
                        subtitle: Text("\u20B9${totalProductPrice.toStringAsFixed(2)}"),
                        trailing: Text("Qty: $qty"),
                      );
                    }).toList(),
                  ),
              ),
            ),
          ),
    );
  }
}
