import 'package:flutter/material.dart';

class CollectionPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Collections')),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.local_grocery_store),
            title: Text('Vegetables Collection'),
          ),
          ListTile(
            leading: Icon(Icons.fastfood),
            title: Text('Snacks Collection'),
          ),
          ListTile(
            leading: Icon(Icons.local_drink),
            title: Text('Beverages Collection'),
          ),
        ],
      ),
    );
  }
}
