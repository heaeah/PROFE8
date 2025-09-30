import 'package:flutter/material.dart';
import '../models/dessert.dart';
import '../widgets/dessert_card.dart';

class MenuPage extends StatelessWidget {
  final List<Dessert> desserts = [
    Dessert(
      name: 'Chocolate Cake',
      description: 'Rich, moist chocolate cake with ganache',
      price: 45.99,
      imageUrl:
          'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400',
      category: 'Cakes',
    ),
    Dessert(
      name: 'Vanilla Cupcakes',
      description: 'Light and fluffy vanilla cupcakes',
      price: 24.99,
      imageUrl:
          'https://images.unsplash.com/photo-1587668178277-295251f900ce?w=400',
      category: 'Cupcakes',
    ),
    Dessert(
      name: 'Fruit Tarts',
      description: 'Fresh seasonal fruit on pastry cream',
      price: 35.99,
      imageUrl:
          'https://images.unsplash.com/photo-1565958011703-44f9829ba187?w=400',
      category: 'Tarts',
    ),
    Dessert(
      name: 'Macarons',
      description: 'Delicate French macarons, assorted flavors',
      price: 28.99,
      imageUrl:
          'https://images.unsplash.com/photo-1569864358642-9d1684040f43?w=400',
      category: 'Pastries',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dessert Menu'),
        backgroundColor: Colors.pink[300],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio:
                0.75, // Changed from 0.8 to 0.75 to give more height
          ),
          itemCount: desserts.length,
          itemBuilder: (context, index) {
            return DessertCard(
              dessert: desserts[index],
              onTap: () {
                _showDessertDetails(context, desserts[index]);
              },
            );
          },
        ),
      ),
    );
  }

  void _showDessertDetails(BuildContext context, Dessert dessert) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(dessert.name),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  dessert.imageUrl,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 150,
                      color: Colors.pink[100],
                      child:
                          Icon(Icons.cake, size: 50, color: Colors.pink[400]),
                    );
                  },
                ),
              ),
              SizedBox(height: 10),
              Text(dessert.description),
              SizedBox(height: 10),
              Text(
                'Price: \$${dessert.price.toStringAsFixed(2)}',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Close'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${dessert.name} added to cart!'),
                    backgroundColor: Colors.pink[400],
                  ),
                );
              },
              child: Text('Add to Cart'),
            ),
          ],
        );
      },
    );
  }
}
