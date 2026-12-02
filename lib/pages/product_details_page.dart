import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:readmore_flutter/readmore_flutter.dart';
import 'package:untitled/models/product.dart';

class ProductDetailsPage extends StatelessWidget {
  ProductDetailsPage({super.key});

  final device = Get.mediaQuery.devicePixelRatio.toInt();

  @override
  Widget build(BuildContext context) {
    final product = Get.arguments as Product;
    return Scaffold(
      appBar: AppBar(
        title: FittedBox(child:
            Text(product.title),
        ),
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green)
            ),
            child: Image.network(product.thumbnail,
              width: double.infinity,
              height: 300,
              cacheHeight: 300 * device,
              cacheWidth: 200 * device,
            ),
          ),
          ReadMore(product.description
            ,style: TextStyle(fontSize: 16, color: Colors.black),
            minLines: 1,
            readMoreText: 'Read more',
            readLessText: 'Read less',
            readMoreStyle: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
            readMoreIconVisible: true,
            readMoreIcon: Icons.keyboard_arrow_down,
            readLessIcon: Icons.keyboard_arrow_up,
            iconSize: 20,
            alignCenter: false,),
        ],
      ),
    );
  }
}
