import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/grocery_provider.dart';

class ProductTile extends StatelessWidget {
  final Product product;

  const ProductTile({required this.product});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<GroceryProvider>(context);
    return Card(
      child: ListTile(
        leading: Image.network(product.imageUrl),
        title: Text(product.name),
        subtitle: Text('₹${product.price}'),
        trailing: Wrap(
          spacing: 12,
          children: [
            IconButton(
              icon: Icon(Icons.favorite_border),
              onPressed: () => provider.addToWishlist(product),
            ),
            IconButton(
              icon: Icon(Icons.add_shopping_cart),
              onPressed: () => provider.addToCart(product),
            ),
          ],
        ),
      ),
    );
  }
}
