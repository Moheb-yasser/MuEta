import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled/pages/product_page.dart';
import 'package:untitled/services/store_service.dart';

class CategoriesPage extends StatefulWidget {
   CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {

  final categories =<String>[].obs;

 @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ShowCategories();
  }

  Future<void> ShowCategories() async {
    final service =StoreService();
    categories.value = await service.loadCategories();
    print(categories);
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            child: Obx( () {
              return ListView.builder(
                itemCount: categories.length,
                itemBuilder: (_, index) =>
                    ListTile(
                      title: Text(categories[index]),
                      trailing: IconButton(onPressed: () => {
                        Get.to( () => ProductPage(), arguments: categories[index])
                        }
                          , icon: const Icon(Icons.arrow_right)),
                    ),
              );
            }
            )
        ),
    );
  }
}
