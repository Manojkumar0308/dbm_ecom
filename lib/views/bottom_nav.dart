

import 'package:dbm_ecom/viewmodel/cart_provider.dart';
import 'package:dbm_ecom/views/cart_screen.dart';
import 'package:dbm_ecom/views/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class BottomNavscreen extends StatefulWidget {
  const BottomNavscreen({super.key});

  @override
  State<BottomNavscreen> createState() => _BottomNavscreenState();
}

class _BottomNavscreenState extends State<BottomNavscreen> {
  int _currentIndex = 0;
late List<GlobalKey<NavigatorState>> _navigatorKeys;
  final List<Widget> _screens = [
    const HomeScreen(),
    const Center(child: Text('More Screen')),
    const CartScreen(),
    const Center(child: Text('Offer Screen')),
    const Center(child: Text('Other Screen')),
  ];

   void _onTabTapped(int index) {
    if (_currentIndex == index) {
     
      _navigatorKeys[index].currentState?.popUntil((route) => route.isFirst);
    } else {
      setState(() {
        _currentIndex = index;
      });
    }
  }

  List<Widget> _buildOffstageNavigators() {
    return List.generate(_screens.length, (index) {
      return Offstage(
        offstage: _currentIndex != index,
        child: Navigator(
          key: _navigatorKeys[index],
          onGenerateRoute: (_) =>
              MaterialPageRoute(builder: (_) => _screens[index]),
        ),
      );
    });
  }
@override
  void initState() {
   _navigatorKeys =
        List.generate(_screens.length, (_) => GlobalKey<NavigatorState>());
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: _buildOffstageNavigators(),
      ),
    
     
      floatingActionButton: Builder(
        builder: (context) {
          return FloatingActionButton(
            
            backgroundColor: Colors.white,
            onPressed: () {        
              _onTabTapped(2);
           
   
    } ,
            child:  Stack(
    clipBehavior: Clip.none,
    children: [
         
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.green, width: 4),
            ),
            child: const Center(
              child: Icon(Icons.shopping_cart, color: Colors.green),
            ),
          ),
     
          Positioned(
            right: 20,
            top: -4,
            child: Visibility(
visible:cart.itemCount == 0?false:true ,
              child: Consumer<CartProvider>(
                builder: (context, cart, child) { if (cart.itemCount == 0) return const SizedBox();
                return Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child:  Text(
                     cart.itemCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
                 },
                
              ),
            ),
          ),
    ],
  ),
            
          );
        }
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    
      bottomNavigationBar: SafeArea(
        child: BottomAppBar(
          shape: const CircularNotchedRectangle(),
        color: Colors.green,
       
       
        child: SizedBox(
         height: 70,
          child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              _buildNavItem(Icons.dashboard, "Home", 0),
              _buildNavItem(Icons.add_home_sharp, "More", 1),
            ],
          ),
          Row(
            children: [
              _buildNavItem(Icons.local_offer, "Offers", 3),
              _buildNavItem(Icons.window, "Other", 4),
            ],
          ),
        ],
          ),
        ),
      
           ),
      ) ,);
  }
  
  Widget _buildNavItem(IconData icon, String label, int index) {
  return MaterialButton(
    minWidth: 60,
    onPressed: () => _onTabTapped(index),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon,
            color: _currentIndex == index ? Colors.white : Colors.blueGrey),
        const SizedBox(height: 4),
        Text(label,
            style: TextStyle(
                color: _currentIndex == index ? Colors.white : Colors.blueGrey,
                fontSize: 12)),
      ],
    ),
  );
}

}
