// my_product.dart
import 'package:flutter/material.dart';
import 'package:flutter_nhom2_buoi7_hoconl/api.dart'; 
import 'package:flutter_nhom2_buoi7_hoconl/product.dart';
import 'package:flutter_nhom2_buoi7_hoconl/product_detail.dart'; 
import 'package:intl/intl.dart'; 

class MyProduct extends StatefulWidget {
  const MyProduct({super.key});

  @override
  State<MyProduct> createState() => _MyProductState();
}

class _MyProductState extends State<MyProduct> {
  
  final currencyFormat = NumberFormat.currency(locale: 'vi_VN', symbol: '₫', decimalDigits: 0);
  static const double usdToVndRate = 24000.0; 
  int _cartCount = 0; 
  
  // thêm sản phẩm vào giỏ hàng
  void _addToCart() {
    setState(() {
      _cartCount++;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Đã thêm sản phẩm vào giỏ hàng!', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.green,
        duration: Duration(milliseconds: 800),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        title: const Text('Danh Sách Sản Phẩm ĐIỆN TỬ', style: TextStyle(color: Colors.white)), 
        backgroundColor: Colors.orange, 
        centerTitle: true,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart, color: Colors.white),
                onPressed: () {
                   ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Tổng số sản phẩm trong giỏ: $_cartCount')),
                  );
                },
              ),
              // số lượng sản phẩm trong giỏ
              if (_cartCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text(
                      '$_cartCount',
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
            ],
          ),
        ],
      ),
      //XỬ LÝ DỮ LIỆU TỪ API 
      body: FutureBuilder<List<Product>>(
        // Gọi hàm API lấy danh mục điện tử
        future: testAPI.getElectronicsProducts(), 
        builder: (context, snapshot){
          if(snapshot.connectionState == ConnectionState.waiting){
            return const Center(child: CircularProgressIndicator());
          }
          else if(snapshot.hasError){
            return Center(child: Text('Lỗi tải dữ liệu: ${snapshot.error}', style: const TextStyle(color: Colors.red)));
          }
          else if(snapshot.hasData && snapshot.data!.isNotEmpty){
            
            // Thêm tiền tố vào tiêu đề sản phẩm
            List<Product> modifiedProducts = snapshot.data!.map((p) {
               p.title = "[ĐIỆN TỬ] ${p.title}";
               return p;
            }).toList();
            
            return _buildGridView(modifiedProducts);
          }
          else {
            return const Center(child: Text('Không tìm thấy sản phẩm điện tử nào.'));
          }
        }
      ),
    );
  }
  
  
  Widget _buildGridView(List<Product> ls){
    return Padding(
      padding: const EdgeInsets.all(4.0), 
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          crossAxisSpacing: 8.0, 
          mainAxisSpacing: 8.0, 
          childAspectRatio: 0.65, 
        ),
        itemCount: ls.length,
        itemBuilder: (context, index){
          return _buildItemCard(ls[index]);
        },
      ),
    );
  }

  // HIỂN THỊ MỘT SẢN PHẨM
  Widget _buildItemCard(Product p){
    double priceVND = p.price * usdToVndRate;
    String formattedPrice = currencyFormat.format(priceVND);
    String rateText = p.rating != null ? p.rating!.rate.toStringAsFixed(1) : '0.0';

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          //XEM CHI TIẾT
          Expanded(
            flex: 3, 
            child: InkWell(
              onTap: () {
                
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailScreen(product: p, formattedPrice: formattedPrice),
                  ),
                );
              },
              child: Image.network(
                p.image,
                width: double.infinity,
                fit: BoxFit.cover, 
                errorBuilder: (context, error, stackTrace) => 
                    const Center(child: Icon(Icons.broken_image, size: 40, color: Colors.grey)),
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator(strokeWidth: 2.0));
                },
              ),
            ),
          ),
          
          // Khu vực Thông tin
          Expanded(
            flex: 2, 
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Tiêu đề
                  Text(
                    p.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13, height: 1.2),
                  ),
                  
                  // Giá
                  Text(
                    formattedPrice,
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),

                  // Rating và Nút Thêm vào Giỏ
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Rating
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 12),
                          Text(rateText, style: const TextStyle(fontSize: 11)),
                          const SizedBox(width: 4),
                          Text(
                            '(${p.rating != null ? p.rating!.count : 0})', 
                            style: const TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                        ],
                      ),
                      
                      // Nút THÊM VÀO GIỎ
                      InkWell(
                        onTap: _addToCart, 
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.orange.shade600,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'Thêm',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}