import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/grocery_provider.dart';
import 'screens/home_page.dart';
import 'screens/wishlist_page.dart';
import 'screens/cart_page.dart';
import 'screens/collection_page.dart';
import 'screens/reference_page.dart';
import 'screens/pickup_page.dart';
import 'screens/order_tracking_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GroceryProvider(),
      child: MaterialApp(
        title: 'Grocery Shopping App',
        theme: ThemeData(primarySwatch: Colors.green),
        home: BottomNav(),
      ),
    );
  }
}

class BottomNav extends StatefulWidget {
  @override
  _BottomNavState createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int _currentIndex = 0;

  final pages = [
    HomePageWithExtras(),
    WishlistPage(),
    CartPage(),
    CollectionPage(),
    ReferencePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Wishlist'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.collections), label: 'Collection'),
          BottomNavigationBarItem(icon: Icon(Icons.share), label: 'Reference'),
        ],
      ),
    );
  }
}

// HomePage with Pickup & Order Tracking buttons
class HomePageWithExtras extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Grocery Home')),
      body: Column(
        children: [
          Expanded(child: HomePage()),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                ElevatedButton.icon(
                  icon: Icon(Icons.schedule),
                  label: Text('Schedule Pickup'),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => PickupPage()));
                  },
                ),
                SizedBox(height: 10),
                ElevatedButton.icon(
                  icon: Icon(Icons.local_shipping),
                  label: Text('Track Order'),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => OrderTrackingPage()));
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
