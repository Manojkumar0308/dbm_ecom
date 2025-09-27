import 'package:flutter/material.dart';


class PopularItems extends StatelessWidget {
   PopularItems({super.key});

  List<String> dealImages = [
'assets/images/deal-1.jpg','assets/images/deal-2.jpg','assets/images/deal-3.jpg','assets/images/deal-4.jpg','assets/images/deal-5.jpg'
  ];

  @override
  Widget build(BuildContext context) {
   
    final size = MediaQuery.of(context).size;

    

    return Card(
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
                  "Popular deals",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    
                  },
                  child: const Text("See All"),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 100, 
              child: ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: dealImages.length,
                itemBuilder: (_, index) {
                  
                  return Padding(
                    padding: const EdgeInsets.only(right: 10.0),
                    child: Container(
                      width: size.width * 0.40,
                      height:size.height*0.10,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                         dealImages[index],
                          fit: BoxFit.cover,
                        
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
