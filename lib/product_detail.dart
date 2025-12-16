import 'package:flutter/material.dart';
import 'package:flutter_nhom2_buoi7_hoconl/product.dart'; 

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  final String formattedPrice;

  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.formattedPrice,
  });

  // Hàm tạo Icon Ngôi sao dựa trên điểm đánh giá (Rating)
  Widget _buildRatingStars(double rate) {
    List<Widget> stars = [];
    int fullStars = rate.floor();
    bool hasHalfStar = (rate - fullStars) >= 0.5;

    for (int i = 0; i < 5; i++) {
      if (i < fullStars) {
        stars.add(const Icon(Icons.star, color: Colors.amber, size: 18));
      } else if (i == fullStars && hasHalfStar) {
        stars.add(const Icon(Icons.star_half, color: Colors.amber, size: 18));
      } else {
        stars.add(const Icon(Icons.star_border, color: Colors.grey, size: 18));
      }
    }
    return Row(children: stars);
  }

  @override
  Widget build(BuildContext context) {
    // Lấy giá trị Rating an toàn
    final double safeRate = product.rating?.rate ?? 0.0;
    final int safeCount = product.rating?.count ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi Tiết Sản Phẩm', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.orange, // Màu cam 
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // anh san pham
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 10.0),
                child: Image.network(
                  product.image,
                  height: 350, 
                  width: double.infinity,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => 
                      const Icon(Icons.broken_image, size: 100, color: Colors.grey),
                ),
              ),
            ),
            
            // gias
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tên Sản Phẩm
                  Text(
                    product.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Giá Tiền
                  Text(
                    formattedPrice,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                  const SizedBox(height: 15),
                  
                  // Rating và Đã Bán
                  Row(
                    children: [
                      _buildRatingStars(safeRate),
                      const SizedBox(width: 8),
                      Text(
                        '${safeRate.toStringAsFixed(1)}/5.0',
                        style: const TextStyle(fontSize: 15, color: Colors.blue, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 15),
                      const VerticalDivider(width: 1),
                      Text(
                        'Đã bán: ${safeCount}+',
                        style: const TextStyle(fontSize: 15, color: Colors.grey),
                      ),
                    ],
                  ),
                  const Divider(height: 30),

                  // Danh mục
                  Text(
                    'Danh mục: ${product.category}',
                    style: const TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                  const SizedBox(height: 20),

                  // Mô Tả
                  const Text(
                    'Chi tiết sản phẩm:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.description,
                    style: const TextStyle(fontSize: 16, height: 1.4),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
      
      // --- 3. BOTTOM BAR HÀNH ĐỘNG (Thêm vào Giỏ hàng & Mua ngay) ---
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Row(
          children: [
            // Nút Thêm vào giỏ
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.orange.shade600, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: IconButton(
                icon: Icon(Icons.shopping_cart_outlined, color: Colors.orange.shade600, size: 30),
                onPressed: () {
                  // Giả lập chức năng Thêm vào Giỏ hàng
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Đã thêm "${product.title}" vào giỏ hàng!')),
                  );
                },
              ),
            ),
            const SizedBox(width: 10),
            // Nút Mua ngay
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Chức năng MUA NGAY cho: ${product.title}')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red, // Màu đỏ nổi bật
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('MUA NGAY', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}