import 'package:flutter/material.dart';

class LayoutExamplesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Layout Examples'),
        backgroundColor: Colors.pink[300],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle(
                '1. Three Text widgets in Row with equal spacing'),
            _buildExample1(),
            SizedBox(height: 20),
            _buildSectionTitle('2. Two buttons in Column, centered'),
            _buildExample2(),
            SizedBox(height: 20),
            _buildSectionTitle('3. Container with padding, margin, background'),
            _buildExample3(),
            SizedBox(height: 20),
            _buildSectionTitle('4. Profile card with Row and Column'),
            _buildExample4(),
            SizedBox(height: 20),
            _buildSectionTitle('5. Responsive layout with Expanded'),
            _buildExample5(),
            SizedBox(height: 20),
            _buildSectionTitle('6. Navigation bar with Row and icons'),
            _buildExample6(),
            SizedBox(height: 20),
            _buildSectionTitle('7. Stack with background and floating button'),
            _buildExample7(),
            SizedBox(height: 20),
            _buildSectionTitle('8. Flexible in Column for dynamic resizing'),
            _buildExample8(),
            SizedBox(height: 20),
            _buildSectionTitle('9. Chat bubble UI with Container'),
            _buildExample9(),
            SizedBox(height: 20),
            _buildSectionTitle('10. Grid-like layout with Row and Column'),
            _buildExample10(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.pink[700],
        ),
      ),
    );
  }

  // 1. Three Text widgets in a Row with equal spacing
  Widget _buildExample1() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text('First', style: TextStyle(fontSize: 16)),
          Text('Second', style: TextStyle(fontSize: 16)),
          Text('Third', style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  // 2. Two buttons in a Column, centered vertically and horizontally
  Widget _buildExample2() {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: () {},
            child: Text('Button 1'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.pink[400]),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {},
            child: Text('Button 2'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.pink[400]),
          ),
        ],
      ),
    );
  }

  // 3. Container with padding, margin, and background color around Text
  Widget _buildExample3() {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.pink[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        'This text has padding, margin, and background color',
        style: TextStyle(fontSize: 16, color: Colors.pink[800]),
        textAlign: TextAlign.center,
      ),
    );
  }

  // 4. Profile card layout with Row (profile picture + name) and Column (details)
  Widget _buildExample4() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.pink[400],
                child: Icon(Icons.person, color: Colors.white, size: 30),
              ),
              SizedBox(width: 16),
              Text(
                'John Doe',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text('Email: john.doe@example.com'),
          Text('Phone: +1 234 567 8900'),
          Text('Location: New York, USA'),
        ],
      ),
    );
  }

  // 5. Responsive layout using Expanded - two containers share screen width
  Widget _buildExample5() {
    return Container(
      height: 100,
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Container(
              margin: EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: Colors.pink[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child:
                    Text('Container 1', style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              margin: EdgeInsets.only(left: 8),
              decoration: BoxDecoration(
                color: Colors.pink[400],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child:
                    Text('Container 2', style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 6. Navigation bar using Row with icons spaced evenly
  Widget _buildExample6() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.pink[50],
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Icon(Icons.home, color: Colors.pink[600], size: 28),
          Icon(Icons.search, color: Colors.pink[600], size: 28),
          Icon(Icons.favorite, color: Colors.pink[600], size: 28),
          Icon(Icons.person, color: Colors.pink[600], size: 28),
          Icon(Icons.settings, color: Colors.pink[600], size: 28),
        ],
      ),
    );
  }

  // 7. Stack layout with background image and floating button overlay
  Widget _buildExample7() {
    return Container(
      height: 150,
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.pink[200]!, Colors.pink[400]!],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                'Background Image Area',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),
          Positioned(
            bottom: 16,
            right: 16,
            child: FloatingActionButton(
              mini: true,
              onPressed: () {},
              backgroundColor: Colors.white,
              child: Icon(Icons.add, color: Colors.pink[600]),
            ),
          ),
        ],
      ),
    );
  }

  // 8. Flexible inside Column to resize widgets dynamically
  Widget _buildExample8() {
    return Container(
      height: 200,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Container(
            height: 40,
            color: Colors.pink[100],
            child: Center(child: Text('Fixed Height Widget')),
          ),
          SizedBox(height: 8),
          Flexible(
            flex: 2,
            child: Container(
              width: double.infinity,
              color: Colors.pink[200],
              child: Center(child: Text('Flexible Widget (2x)')),
            ),
          ),
          SizedBox(height: 8),
          Flexible(
            flex: 1,
            child: Container(
              width: double.infinity,
              color: Colors.pink[300],
              child: Center(child: Text('Flexible Widget (1x)')),
            ),
          ),
        ],
      ),
    );
  }

  // 9. Chat bubble UI using Container with padding, margin, and rounded borders
  Widget _buildExample9() {
    return Column(
      children: [
        // Sent message (right aligned)
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              margin: EdgeInsets.only(left: 50, bottom: 8),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.pink[400],
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(4),
                ),
              ),
              child: Text(
                'Hello! How are you?',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        // Received message (left aligned)
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.only(right: 50),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                  bottomLeft: Radius.circular(4),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Text(
                'I\'m doing great, thanks!',
                style: TextStyle(color: Colors.black87),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // 10. Row and Column combination for grid-like layout without GridView
  Widget _buildExample10() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 60,
                  margin: EdgeInsets.only(right: 8, bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.pink[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(child: Text('Item 1')),
                ),
              ),
              Expanded(
                child: Container(
                  height: 60,
                  margin: EdgeInsets.only(left: 8, bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.pink[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(child: Text('Item 2')),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 60,
                  margin: EdgeInsets.only(right: 8, top: 8),
                  decoration: BoxDecoration(
                    color: Colors.pink[300],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(child: Text('Item 3')),
                ),
              ),
              Expanded(
                child: Container(
                  height: 60,
                  margin: EdgeInsets.only(left: 8, top: 8),
                  decoration: BoxDecoration(
                    color: Colors.pink[400],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(child: Text('Item 4')),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
