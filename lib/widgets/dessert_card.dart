import 'package:flutter/material.dart';
import '../models/dessert.dart';

class DessertCard extends StatelessWidget {
  final Dessert dessert;
  final VoidCallback? onTap;

  const DessertCard({
    Key? key,
    required this.dessert,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: _buildImage(),
            ),
            Expanded(
              flex: 2,
              child: _buildContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    return ClipRRect(
      borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      child: Image.network(
        dessert.imageUrl,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              color: Colors.pink[50],
            ),
            child: Icon(
              Icons.cake,
              size: 50,
              color: Colors.pink[300],
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: EdgeInsets.all(8), // Reduced padding from 12 to 8
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: _buildTitle(),
          ),
          SizedBox(height: 2), // Reduced spacing
          Flexible(
            child: _buildDescription(),
          ),
          SizedBox(height: 4), // Reduced spacing
          _buildPriceAndCategory(),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      dessert.name,
      style: TextStyle(
        fontSize: 14, // Reduced from 16
        fontWeight: FontWeight.bold,
        color: Colors.pink[700],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildDescription() {
    return Text(
      dessert.description,
      style: TextStyle(
        fontSize: 10, // Reduced from 12
        color: Colors.grey[600],
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildPriceAndCategory() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            '\$${dessert.price.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 12, // Reduced from 14
              fontWeight: FontWeight.bold,
              color: Colors.green[600],
            ),
          ),
        ),
        Flexible(
          child: Container(
            padding: EdgeInsets.symmetric(
                horizontal: 6, vertical: 2), // Reduced padding
            decoration: BoxDecoration(
              color: Colors.pink[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              dessert.category,
              style: TextStyle(
                fontSize: 9, // Reduced from 10
                color: Colors.pink[700],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
