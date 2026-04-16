import 'package:flutter/material.dart';
import '../model/news_model.dart';

class NewsProvider with ChangeNotifier {
  List<News> _newsList = [];
  List<News> _filteredNewsList = [];
  final List<News> _favorites = [];
  bool _isLoading = false;
  String? _error;

  List<News> get newsList => _filteredNewsList;
  List<News> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Dữ liệu mẫu (Mock Data)
  final List<Map<String, dynamic>> _mockData = [
    {
      "id": 1,
      "title": "Sự Trỗi Dậy Của AI Trong Nghệ Thuật Số",
      "body": "Trí tuệ nhân tạo đang thay đổi hoàn toàn cách chúng ta định nghĩa về sự sáng tạo. Từ những bức tranh được vẽ tự động đến âm nhạc do AI soạn thảo, ranh giới giữa con người và máy móc ngày càng mờ nhạt. Các chuyên gia dự đoán trong 5 năm tới, AI sẽ trở thành cộng sự đắc lực của mọi nghệ sĩ.",
      "imageUrl": "https://images.unsplash.com/photo-1675271591211-126ad94e495d?w=800",
      "date": "24/05/2024"
    },
    {
      "id": 2,
      "title": "Khám Phá Vũ Trụ: Sứ Mệnh Sao Hỏa Mới",
      "body": "NASA vừa công bố kế hoạch đưa con người lên Sao Hỏa vào năm 2030. Đây là bước tiến lớn nhất trong lịch sử khám phá không gian của nhân loại. Công nghệ tên lửa mới cho phép rút ngắn thời gian di chuyển xuống còn 6 tháng, mở ra kỷ nguyên mới cho việc định cư ngoài trái đất.",
      "imageUrl": "https://images.unsplash.com/photo-1614728894747-a83421e2b9c9?w=800",
      "date": "22/05/2024"
    },
    {
      "id": 3,
      "title": "Xu Hướng Sống Xanh Tại Các Đô Thị Lớn",
      "body": "Việc tích hợp cây xanh vào các tòa nhà chọc trời đang trở thành tiêu chuẩn mới trong kiến trúc đô thị. Không chỉ giúp làm mát không khí, những 'khu rừng thẳng đứng' này còn cải thiện sức khỏe tinh thần cho cư dân và giảm thiểu ô nhiễm tiếng ồn hiệu quả.",
      "imageUrl": "https://images.unsplash.com/photo-1530629013299-6cb10d168419?w=800",
      "date": "20/05/2024"
    },
    {
      "id": 4,
      "title": "Cách Mạng Xe Điện: Tương Lai Không Khí Thải",
      "body": "Các hãng xe lớn trên thế giới đang đẩy nhanh quá trình chuyển đổi sang xe điện hoàn toàn. Với sự cải tiến về công nghệ pin và hạ tầng sạc, xe điện giờ đây có thể đi được quãng đường xa hơn và sạc nhanh hơn bao giờ hết, góp phần bảo vệ môi trường bền vững.",
      "imageUrl": "https://images.unsplash.com/photo-1593941707882-a5bba14938c7?w=800",
      "date": "18/05/2024"
    },
    {
      "id": 5,
      "title": "Ẩm Thực Chay: Hương Vị Mới Cho Sức Khỏe",
      "body": "Chế độ ăn dựa trên thực vật không còn nhàm chán như trước. Những đầu bếp hàng đầu đang sáng tạo ra các món chay với hương vị tinh tế không kém gì món mặn, thu hút hàng triệu người trẻ tham gia vào lối sống lành mạnh và nhân văn này.",
      "imageUrl": "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800",
      "date": "15/05/2024"
    }
  ];

  Future<void> fetchNews() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Giả lập thời gian tải từ server 1.5 giây
      await Future.delayed(const Duration(milliseconds: 1500));
      
      _newsList = _mockData.map((item) => News(
        id: item['id'],
        title: item['title'],
        body: item['body'],
        imageUrl: item['imageUrl'],
        date: item['date'],
      )).toList();
      
      _filteredNewsList = _newsList;
    } catch (e) {
      _error = 'Không thể tải dữ liệu mẫu.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void searchNews(String query) {
    if (query.isEmpty) {
      _filteredNewsList = _newsList;
    } else {
      _filteredNewsList = _newsList
          .where((news) => news.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  void toggleFavorite(News news) {
    final index = _favorites.indexWhere((item) => item.id == news.id);
    if (index >= 0) {
      _favorites.removeAt(index);
    } else {
      _favorites.add(news);
    }
    notifyListeners();
  }

  bool isFavorite(News news) {
    return _favorites.any((item) => item.id == news.id);
  }
}
