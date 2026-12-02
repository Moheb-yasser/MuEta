import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:untitled/models/product.dart';
import 'package:untitled/pages/product_details_page.dart';
import 'package:untitled/services/store_service.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {

  final products =<Product>[].obs;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    showProducts();
  }

  Future<void> showProducts() async {
    final service = StoreService();
    products.value = await service.loadProductsByCategory(Get.arguments);
    print(products);
  }

  var isList = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(actions:
      [IconButton(
          onPressed: (){
            setState(() {
              isList =! isList;
            });
          },
          icon: isList? const Icon(Icons.grid_3x3): const Icon(Icons.list)
      )],
      ),
      body: SafeArea(
          child: Obx(() =>
            isList? _buildProductList() : _buildProductGrid()
          )
      ),
    );
  }

  Widget _buildProductList(){

    final device = Get.mediaQuery.devicePixelRatio.toInt();

    return ListView.builder(
        itemCount: products.length,
        scrollCacheExtent: ScrollCacheExtent.viewport(0.5),
        itemBuilder: (_, index) =>
        /// Has huge advantages over native languages
        /// (ready to use positions,...) plus responsive.
        // ListTile(
        //   title: Text(products[index].title),
        //
        //   trailing: Text("Price : ${products[index].price.toString()}"),
        // ),

        Card(
          elevation: 8,
          child: InkWell(
            onTap: (){
              onProductTapped(products[index]);
            },
            child: Row(children: [

              /// Cons (1): Never leave Images unconstrained => width and height.
              Container(
                margin: EdgeInsets.all(8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.green)
                ),

                /// Cached Network Image usage to cache image.
                child: CachedNetworkImage(imageUrl:
                products[index].thumbnail,
                  placeholder: (context, url) => CircularProgressIndicator(),
                  errorWidget: (context, url, error) => Icon(Icons.error),
                  fit: BoxFit.contain,
                  width: 200,
                  height: 200,
                  memCacheHeight: 200 * device,
                  memCacheWidth: 200 * device,
                ),

                // child: Image.network(products[index].thumbnail,
                //   width: 200,
                //   height: 200,
                //   cacheHeight: 200 * device,
                //   cacheWidth: 200 * device,
                // ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(products[index].title),
                      Text(products[index].price.toString()
                        ,style: const
                        TextStyle(color: Colors.purple
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            ),
          ),
        )
    );

  }

  Widget _buildProductGrid(){

    final device = Get.mediaQuery.devicePixelRatio.toInt();

    /// "gridDelegate" means how much columns should the grid have plus the
    /// spacing between the elements.

    return GridView.builder(
        itemCount: products.length,
        gridDelegate:
    SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:
    2,mainAxisSpacing: 4, crossAxisSpacing:4 ,
    ),
        itemBuilder: (_,index) => InkWell(
          onTap: (){
            onProductTapped(products[index]);
          },
          child: Card(
            elevation: 4,
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child:

                    /// Cached Network Image usage to cache image.
                    CachedNetworkImage(imageUrl:
                    products[index].thumbnail,
                        placeholder: (context, url) => CircularProgressIndicator(),
                        errorWidget: (context, url, error) => Icon(Icons.error),
                        fit: BoxFit.contain,
                        width: 200,
                        height: 200,
                        memCacheHeight: 200 * device,
                        memCacheWidth: 200 * device,
                    ),
                  // Image.network(
                  //   products[index].thumbnail,
                  //   fit: BoxFit.contain,
                  //   cacheHeight: 200 * device,
                  //   cacheWidth: 200 * device,
                  // ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Text(
                          products[index].title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '\$${products[index].price}',
                        style: const TextStyle(
                          color: Colors.purple,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
    );

  }

  void onProductTapped(Product product){
    Get.to(() => ProductDetailsPage(),arguments: product);
  }

}
