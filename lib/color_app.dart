import 'package:flutter/material.dart';
import 'dart:math'; 



// thay đổi màu nền
class ColorChangerApp extends StatefulWidget {
  const ColorChangerApp({super.key});

  @override
  State<ColorChangerApp> createState() => _ColorChangerAppState();
}

class _ColorChangerAppState extends State<ColorChangerApp> {
  // Biến trạng thái: lưu màu nền hiện tại. Khởi tạo màu Tím.
  Color _backgroundColor = Colors.purple; 

  
  final Random _random = Random(); 

  
  void _changeColor() {
  
    final newColor = Color.fromARGB(
      255, // 
      _random.nextInt(256), // Red: Giá trị ngẫu nhiên từ 0 đến 255
      _random.nextInt(256), // Green: Giá trị ngẫu nhiên từ 0 đến 255
      _random.nextInt(256), // Blue: Giá trị ngẫu nhiên từ 0 đến 255
    );

    
    setState(() {
      _backgroundColor = newColor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
      backgroundColor: _backgroundColor, 
      
      appBar: AppBar(
        title: const Text('Ứng dụng Đổi Màu Nền'),
        // Đặt AppBar trong suốt để hòa hợp với màu nền
        backgroundColor: Colors.transparent, 
        elevation: 0,
      ),
      
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Hiển thị chữ "Màu hiện tại"
            const Text(
              'Màu hiện tại',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white, // Màu chữ trắng để nổi bật trên mọi nền
                shadows: [
                   Shadow(offset: Offset(1.0, 1.0), blurRadius: 3.0, color: Colors.black54)
                ]
              ),
            ),
            
            // Hiển thị tên màu (Tím ban đầu, hoặc Ngẫu nhiên sau đó)
            Text(
              _backgroundColor == Colors.purple ? 'Tím' : 'Ngẫu nhiên',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                color: Colors.white, 
                shadows: [
                   Shadow(offset: Offset(1.0, 1.0), blurRadius: 3.0, color: Colors.black54)
                ]
              ),
            ),
            const SizedBox(height: 50),
            
            // Nút "Đổi màu"
            ElevatedButton(
              onPressed: _changeColor, // Gọi hàm đổi màu
              
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white, // Màu nút trắng
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              child: const Text('Đổi màu'),
            ),
          ],
        ),
      ),
      
      // Thêm nút Reset nếu cần thiết (tham khảo từ hình ảnh bài tập 1)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _backgroundColor = Colors.purple; // Reset về màu Tím ban đầu
          });
        },
        backgroundColor: Colors.grey,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}