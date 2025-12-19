import 'package:flutter/material.dart';
import 'package:footware_client/pages/product_description_page.dart';
import '../widgets/drop_down_btn.dart';
import '../widgets/multi_select_drop_down.dart';
import '../widgets/product_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'BikeHub Store',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.logout),
          ),
        ],
      ), // AppBar
      body: Column(
        children: [
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, index) {
                return const Padding(
                  padding: EdgeInsets.all(6),
                  child: Chip(
                    label: Text('Category'),
                  ),
                );
              },
            ), // ListView.builder
          ), // SizedBox
          Row(
            children: [
              Flexible(
                child: DropDownBtn(
                  items: ['Rs: Low to Ligh', 'Rs: High to Low'],
                  selectedItemText: 'Sort',
                 onSelected: (selected) {},
                ),
              ),
              Flexible(
                  child: MultiSelectDropDown(
                  items: const ['item1', 'item2', 'item3'],
                  onSelectionChanged: (selectedItems) {},
              ))
            ],
          ),
          Expanded(
            child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
              childAspectRatio: 0.8,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8
            ),
                itemCount: 10,
                itemBuilder: (context, index) {
              return ProductCard(name: 'Puma FootWare',
                imageUrl: 'https://www.tu5.vn/uploads/images/yeu-to-anh-huong-gia-xe-yaz-125.jpeg',
                price: 200,
                offerTag: '30% off',
                onTap: (){
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProductDescriptionPage(),
                      ),
                  );
                },
              );
                }),
          )
        ],
      ), // Column
    ); // Scaffold
  }
}
