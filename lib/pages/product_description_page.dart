import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProductDescriptionPage extends StatelessWidget {
  const ProductDescriptionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Product Details',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ), // AppBar
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                'https://www.tu5.vn/uploads/images/Yaz125rr-Movistar-2022-code-bien-so-dep-tai-Tu-5-premium.jpg',
                fit: BoxFit.contain,
                width: double.infinity,
                height: 200, // Adjust the size accordingly
              ), // Image.network
            ), // ClipRRect
            const SizedBox(height: 20),
            Text(
              'Yaz 125 Movistar',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ), // TextStyle
            ), // Text
            const SizedBox(height: 20),
            Text(
              'Product Description',
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ), // Text
            const SizedBox(height: 20),
            Text(
              'Rs. 300',
              style: TextStyle(
                fontSize: 20,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ), // TextStyle
            ), // Text
            const SizedBox(height: 20),
            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ), // OutlineInputBorder
                labelText: 'Enter your Billing Address',
              ), // InputDecoration
            ), // TextField
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity, // Make the button expand to the width of the screen
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.indigo,
                ),
                child: const Text(
                  'Buy Now',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ), // Text
                onPressed: () {
                },
              ), // ElevatedButton
            ), // SizedBox
          ],
        ), // Column
      ), // SingleChildScrollView
    ); // Scaffold
  }
}
