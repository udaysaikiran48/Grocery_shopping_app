import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/grocery_provider.dart';

class CartPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<GroceryProvider>(context);
    double total = provider.cart.fold(0, (sum, item) => sum + item.price);

    return Scaffold(
      appBar: AppBar(title: Text('Cart')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: provider.cart.length,
              itemBuilder: (context, index) {
                final product = provider.cart[index];
                return ListTile(
                  leading: Image.network(product.imageUrl),
                  title: Text(product.name),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => provider.removeFromCart(product),
                  ),
                );
              },
            ),
          ),
          Text('Total: ₹$total', style: TextStyle(fontSize: 20)),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}
