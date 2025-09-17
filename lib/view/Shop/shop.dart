import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../community/community.dart';
import '../home/home_screen.dart';
import '../favourite/favourite_screen.dart';
import 'widgets/shop_appbar.dart';
import 'widgets/shop_list.dart';

class Shop_Screen extends StatelessWidget {
  const Shop_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ProductAppBar(),
      body:  ProductList(),
    );
  }
}
