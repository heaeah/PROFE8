import 'package:flutter/material.dart';

class GalleryPage extends StatelessWidget {
  final List<GalleryItem> galleryItems = [
    GalleryItem(
      'Wedding Cake',
      'Beautiful 3-tier wedding cake',
      'https://images.unsplash.com/photo-1621303837174-89787a7d4729?w=400',
    ),
    GalleryItem(
      'Birthday Cupcakes',
      'Colorful birthday cupcakes',
      'https://images.unsplash.com/photo-1587668178277-295251f900ce?w=400',
    ),
    GalleryItem(
      'Chocolate Tart',
      'Decadent chocolate tart',
      'https://images.unsplash.com/photo-1565958011703-44f9829ba187?w=400',
    ),
    GalleryItem(
      'Macarons Tower',
      'Elegant macaron tower',
      'https://images.unsplash.com/photo-1569864358642-9d1684040f43?w=400',
    ),
    GalleryItem(
      'Fruit Platter',
      'Fresh fruit arrangement',
      'https://images.unsplash.com/photo-1488477181946-6428a0291777?w=400',
    ),
    GalleryItem(
      'Mini Pastries',
      'Assorted mini pastries',
      'https://images.unsplash.com/photo-1571115764595-644a1f56a55c?w=400',
    ),
    GalleryItem(
      'Red Velvet Cake',
      'Classic red velvet with cream cheese',
      'https://images.unsplash.com/photo-1586985289688-ca3cf47d3e6e?w=400',
    ),
    GalleryItem(
      'Lemon Bars',
      'Tangy lemon bars with powdered sugar',
      'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=400',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Our Creations'),
        backgroundColor: Colors.pink[300],
      ),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.8,
          ),
          itemCount: galleryItems.length,
          itemBuilder: (context, index) {
            return _buildGalleryCard(galleryItems[index], context);
          },
        ),
      ),
    );
  }

  Widget _buildGalleryCard(GalleryItem item, BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          _showItemDetails(context, item);
        },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.network(
                  item.imageUrl,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(12)),
                        gradient: LinearGradient(
                          colors: [Colors.pink[100]!, Colors.pink[200]!],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.cake,
                          size: 50,
                          color: Colors.pink[400],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink[700],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      item.description,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[600],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showItemDetails(BuildContext context, GalleryItem item) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(item.title),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  item.imageUrl,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 200,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        gradient: LinearGradient(
                          colors: [Colors.pink[100]!, Colors.pink[200]!],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.cake,
                          size: 60,
                          color: Colors.pink[400],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 16),
              Text(
                item.description,
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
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
                    content: Text('${item.title} added to favorites!'),
                    backgroundColor: Colors.pink[400],
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink[400],
              ),
              child: Text('Add to Favorites'),
            ),
          ],
        );
      },
    );
  }
}

class GalleryItem {
  final String title;
  final String description;
  final String imageUrl;

  GalleryItem(this.title, this.description, this.imageUrl);
}
