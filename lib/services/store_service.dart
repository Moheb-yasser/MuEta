import 'dart:convert';
import 'dart:isolate';

import 'package:dio/dio.dart';
import 'package:untitled/models/product.dart';

class StoreService {
  late final dio = Dio();
  /// We used late to convert it into lazy loading (we will never create the
  /// object unless we called it).


  Future<List<String>> loadCategories() async {
    try {
      final resp = await dio.get('https://dummyjson.com/products/category-list');
      /// What return is list of dynamic even if all the inside are strings.
      /// Plus it is in code as Dynamic (Outside : dynamic, Inside: List of dynamic).
      /// ###########################################
      /// End Goal convert (cast) to list of Strings.
      /// ##########################################
      /// Dynamic => list of dynamic => list of string.
      /// We could not convert list of dynamic NOT EQUAL list of string plus we
      /// could not convert Dynamic => list of string directly.
      /// person => student (correct).
      /// list<person> => list<student> (incorrect).
      /// because Generics.
      /// ######################################################
      /// ###################### Generics ######################
      /// ######################################################
      if (resp.statusCode == 200){
        /// Outside "Dynamic" to inside "list of Dynamic".
        final result = resp.data as List<dynamic>;
        /// As Generics rules we could not directly cast
        /// list of dynamic => list of string.
        /// so that [ final categories = result as List<String>; ] is incorrect.
      
        final categories = result.map((a) => a.toString()).toList();
        return categories;
      }
      else{
        return [];
      }
      /// Catch exactly if connection become unstable middle the receiving
      /// request, should also have another implementation (depose or stop the
      /// service or wait for small duration and display either error message or
      /// page).
    } on DioException catch (e) {
      // TODO
      if (e.type == DioExceptionType.connectionError){
        print('internet failed');
      }
      return [];
    } catch (a){
      return [];
    }
  }

  Future<List<Product>> loadProductsByCategory (String category) async {
    final resp = await dio.get(
        'https://dummyjson.com/products/category/$category',
        /// As we better do the (Json => dart type) part out of
        /// [Json => dart types => Model] journey inside the Isolate
        /// to reduce CPU usage headache.
      options: Options(responseType: ResponseType.plain)
    );
    if (resp.statusCode == 200){
      // final titles = <String>[];
      // for (final product in resp.data['products']){
      //   titles.add(product['title']);
      // }
      // return titles;

      /// We use " jsonEncode(resp.data) " as we our mode need string as input
      /// while the data is automatically converted to dynamic.
      // final productResp = productResponseFromJson(jsonEncode(resp.data));
      // return productResp.products;

      /// As the [Json => dart types => Model] journey is execution task using
      /// "await" wouldn't help as much so that we use Isolate.
      final products = await Isolate.run((){
        /// The (Json => dart type) implementation inside to reduce CPU usage headache.

        final productResp = productResponseFromJson(resp.data);
        return productResp.products;
      });
      return products;

    }
    return [];
  }

}