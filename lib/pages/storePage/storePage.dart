import 'package:flutter/material.dart';
import 'package:testing/pages/storePage/widgets/menuItem.dart';
import 'package:testing/pages/storePage/widgets/shopDescription.dart';
import 'package:testing/pages/storePage/widgets/statsCardRow.dart';

class StorePage extends StatelessWidget {
  const StorePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Toko Saya',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StatsCardRow(),
              SizedBox(height: 24),
              ShopDescriptionWidget(),
              SizedBox(height: 24),
              MenuItemsWidget(),
            ],
          ),
        ),
      ),
    );
  }
}