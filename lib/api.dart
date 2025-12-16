// api.dart
import 'package:dio/dio.dart';
import 'package:flutter_nhom2_buoi7_hoconl/product.dart';

class API{
  
  // Hàm lấy danh sách sản phẩm ĐIỆN TỬ
  Future<List<Product>> getElectronicsProducts() async {
    final dio = Dio(); 
    // ⭐ URL CHỈ LẤY DANH MỤC ELECTRONICS ⭐
    var url = 'https://fakestoreapi.com/products/category/electronics'; 
    
    try {
      var response = await dio.request(url);
      
      if (response.statusCode == 200 && response.data is List){
        List data = response.data;
        List<Product> ls = data.map((json) => Product.fromJson(json)).toList();
        return ls;
      }
      else{
        print("Lỗi API: Status code ${response.statusCode}");
        return [];
      }
    } catch (e) {
      // In lỗi ra console để debug
      print("Lỗi kết nối API hoặc Parsing: $e"); 
      return [];
    }
  }
  // Hàm getAllProduct() cũ đã được loại bỏ hoặc không cần thiết
}
var testAPI = API();