import 'article.dart';
///newapi
class NewsService {
  
  Future<List<Article>> fetchNews() async {  //vd gia lap du lieu mau
    
    await Future.delayed(const Duration(milliseconds: 800)); //gia lap loading nhe de muot

    return [
      Article(
        title: "Giá vàng SJC lập đỉnh mới: Chuyên gia khuyến cáo nên chốt lời",
        description: "Thị trường vàng trong nước tiếp tục nóng lên, vượt mốc 90 triệu đồng/lượng. Các quỹ đầu tư lớn đang dần bán ra.",
        urlToImage: "https://media.istockphoto.com/id/1210955673/vi/anh/v%C3%B2ng-%C4%91eo-tay-v%C3%A0ng.jpg?s=2048x2048&w=is&k=20&c=176XCfweHoCI4Kq8rP2JnT_jqokhdrSUPcNC66mznrQ=",
        url: "https://vnexpress.net",
        publishedAt: "2025-12-04T08:30:00Z",
      ),
      Article(
        title: "Hồ chứa hơn 1.000 tỷ đồng mới vận hành bị nứt, thấm",
        description: "Theo Công ty TNHH MTV Khai thác các công trình thủy lợi Ninh Thuận – đơn vị vận hành, hồ Sông Than khởi công năm 2018, khánh thành ngày 20/9. Từ cuối tháng 10, đơn vị phát hiện 6 vết nứt bêtông chạy dọc mặt đập, dài hơn 92 m, rộng 5-40 mm..",
        urlToImage: "https://i1-vnexpress.vnecdn.net/2025/12/09/a-nh-ma-n-hi-nh-2025-12-09-lu-5821-7774-1765271059.png?w=1020&h=0&q=100&dpr=1&fit=crop&s=7y6-1mnu861PCppxH-k1YQ",
        url: "https://vnexpress.net",
        publishedAt: "2025-12-04T07:00:00Z",
      ),
      Article(
        title: "Vùng áp thấp xuất hiện ở Nam Biển Đông",
        description: "Vùng áp thấp vừa hình thành ở phía nam Biển Đông được dự báo kết hợp với không khí lạnh gây gió mạnh cấp 6-7, giật cấp 8-9 trên vùng biển từ Khánh Hòa đến Cà Mau..",
        urlToImage: "https://i1-vnexpress.vnecdn.net/2025/12/09/Anh-chup-Man-hinh-2025-12-09-l-4083-5971-1765266026.png?w=1020&h=0&q=100&dpr=1&fit=crop&s=zTTGIE1dRXrBAG-kBfdOIQ", 
        url: "https://vnexpress.net",
        publishedAt: "2025-12-03T18:00:00Z",
      ),
      Article(
        title: "Đề xuất miễn VAT trở lại cho phân bón",
        description: "Đại biểu Trần Văn Lâm đề xuất miễn VAT phân bón, nhưng doanh nghiệp sản xuất vẫn được khấu trừ thuế đầu vào như với sản phẩm thức ăn chăn nuôi..",
        urlToImage: "https://i1-kinhdoanh.vnecdn.net/2025/12/09/912-tran-van-lam-1765270498-5941-1765272034.jpg?w=1020&h=0&q=100&dpr=1&fit=crop&s=ZG74iFob5Bh-e0nHVh57Ag", 
        url: "https://vnexpress.net",
        publishedAt: "2025-12-03T10:00:00Z",
      ),
      Article(
        title: "Những lỗi thường gặp và lưu ý khi sử dụng xe SUV hạng sang BMW X5",
        description: "BMW X5 từ lâu đã được xem như biểu tượng của phân khúc SUV hạng sang cỡ trung. Tính đến nay, BMW X5 đã trải qua bốn thế hệ (E53, E70, F15, G05) và giữ vững doanh số ổn định trên toàn cầu. Đây là mẫu SUV hạng sang được đánh giá cao về vận hành, khung gầm tốt và độ an toàn cao.",
        urlToImage: "https://static-images.vnncdn.net/vps_images_publish/000001/000003/2025/12/9/bmw-x5-f15-1334.jpg?width=0&s=L_mP0OUnDxE0LFooNvmeUQ",
        url: "https://https://vietnamnet.vn",
        publishedAt: "2025-12-02T15:20:00Z",
      ),
    
    ];
  }
}