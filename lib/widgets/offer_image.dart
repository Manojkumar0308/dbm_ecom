

import 'package:flutter/material.dart';

class OffersImages extends StatelessWidget {
   OffersImages({super.key});

  List<String> images =[
    'assets/images/offer-1.jpg','assets/images/offer-2.jpg','assets/images/offer-3.jpg','assets/images/offer-4.jpg','assets/images/offer-5.jpg'
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SizedBox(
      height: 150,
      child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: images.length,
        
        itemBuilder: (_,index)=>Padding(
          padding: const EdgeInsets.only(left:10.0),
          child: Container(
            height:size.height*0.20, width:size.width*0.7,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(images[index],fit: BoxFit.cover,)),),
        ),
        ),
    );
  }
}