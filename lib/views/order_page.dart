import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../widgets/custom_button.dart';

class OrderPage extends StatefulWidget {
  @override
  _OrderPageState createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  String selectedDessert = 'Chocolate Cake';
  int quantity = 1;
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Place Order'),
        backgroundColor: Colors.pink[300],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Material Design Dropdown
            Text('Select Dessert:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            DropdownButton<String>(
              value: selectedDessert,
              isExpanded: true,
              items: [
                'Chocolate Cake',
                'Vanilla Cupcakes',
                'Fruit Tarts',
                'Macarons'
              ].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedDessert = newValue!;
                });
              },
            ),

            SizedBox(height: 20),

            // Cupertino Style Picker for Quantity
            Text('Quantity:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Container(
              height: 100,
              child: CupertinoPicker(
                itemExtent: 32,
                onSelectedItemChanged: (int index) {
                  setState(() {
                    quantity = index + 1;
                  });
                },
                children: List<Widget>.generate(20, (int index) {
                  return Center(child: Text('${index + 1}'));
                }),
              ),
            ),

            SizedBox(height: 20),

            // Material Design Date Picker
            Text('Delivery Date:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            ListTile(
              title: Text(
                  '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}'),
              trailing: Icon(Icons.calendar_today),
              onTap: () async {
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(Duration(days: 365)),
                );
                if (picked != null && picked != selectedDate) {
                  setState(() {
                    selectedDate = picked;
                  });
                }
              },
            ),

            SizedBox(height: 30),

            Center(
              child: CustomCateringButton(
                text: 'Place Order',
                icon: Icons.shopping_cart,
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text('Order Confirmed!'),
                        content: Text(
                            '$quantity x $selectedDessert\nDelivery: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: Text('OK'),
                          ),
                        ],
                      );
                    },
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
