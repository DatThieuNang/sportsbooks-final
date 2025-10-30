import 'package:flutter/material.dart';
import '../../domain/entities/entities.dart';

class MemoryDataSource {
  // ==== Catalog demo: 30 quyển khác nhau ====
  final List<Book> _catalog = <Book>[
    // KỸ THUẬT
    Book(
      id: 'b1',
      title: 'Lập Trình Flutter Cơ Bản',
      author: 'Nguyễn An',
      category: 'Kỹ thuật',
      image: 'https://picsum.photos/seed/flutter-basic/300/400',
      price: 150000,
      salePercent: 20,
      salePrice: 120000,
      soldCount: 1234,
      ratingAvg: 4.3,
      description: 'Nhập môn Flutter từ widget đến state.',
      publishedAt: DateTime.now().subtract(const Duration(days: 30)),
      flashSaleEnd: DateTime.now().add(const Duration(hours: 6)),
    ),
    Book(
      id: 'b2',
      title: 'Dart Nâng Cao',
      author: 'Trần Bảo',
      category: 'Kỹ thuật',
      image: 'https://picsum.photos/seed/dart-advanced/300/400',
      price: 180000,
      salePercent: 10,
      salePrice: 162000,
      soldCount: 620,
      ratingAvg: 4.2,
      description: 'Generics, isolates, async/await chuyên sâu.',
      publishedAt: DateTime.now().subtract(const Duration(days: 90)),
    ),
    Book(
      id: 'b3',
      title: 'Clean Architecture',
      author: 'Robert C. Martin',
      category: 'Kỹ thuật',
      image: 'https://picsum.photos/seed/clean-arch/300/400',
      price: 250000,
      salePercent: 15,
      salePrice: 212500,
      soldCount: 560,
      ratingAvg: 4.7,
      description: 'Nguyên lý kiến trúc sạch trong phát triển phần mềm.',
      publishedAt: DateTime.now().subtract(const Duration(days: 200)),
    ),
    Book(
      id: 'b4',
      title: 'Thiết Kế UI/UX Thực Chiến',
      author: 'Lê Mai',
      category: 'Kỹ thuật',
      image: 'https://picsum.photos/seed/uiux/300/400',
      price: 170000,
      salePercent: 0,
      salePrice: 170000,
      soldCount: 310,
      ratingAvg: 4.1,
      description: 'Từ wireframe đến prototype.',
      publishedAt: DateTime.now().subtract(const Duration(days: 60)),
    ),
    Book(
      id: 'b5',
      title: 'Kubernetes Dễ Hiểu',
      author: 'Phạm Cloud',
      category: 'Kỹ thuật',
      image: 'https://picsum.photos/seed/k8s/300/400',
      price: 290000,
      salePercent: 25,
      salePrice: 217500,
      soldCount: 220,
      ratingAvg: 4.0,
      description: 'Triển khai và vận hành k8s cho developer.',
      publishedAt: DateTime.now().subtract(const Duration(days: 150)),
    ),

    // THỂ THAO
    Book(
      id: 'b6',
      title: 'Sức Bền & Chạy Bộ',
      author: 'Phạm Runner',
      category: 'Thể thao',
      image: 'https://picsum.photos/seed/running/300/400',
      price: 110000,
      salePercent: 10,
      salePrice: 99000,
      soldCount: 410,
      ratingAvg: 4.2,
      description: 'Cẩm nang tăng sức bền cho runner.',
      publishedAt: DateTime.now().subtract(const Duration(days: 70)),
    ),
    Book(
      id: 'b7',
      title: 'Bóng Đá Chiến Thuật',
      author: 'Minh Coach',
      category: 'Thể thao',
      image: 'https://picsum.photos/seed/football/300/400',
      price: 140000,
      salePercent: 0,
      salePrice: 140000,
      soldCount: 980,
      ratingAvg: 4.4,
      description: 'Phân tích 4-3-3, 3-5-2 và pressing hiện đại.',
      publishedAt: DateTime.now().subtract(const Duration(days: 220)),
    ),
    Book(
      id: 'b8',
      title: 'Yoga 30 Ngày',
      author: 'Lan Yogi',
      category: 'Thể thao',
      image: 'https://picsum.photos/seed/yoga/300/400',
      price: 125000,
      salePercent: 5,
      salePrice: 118750,
      soldCount: 350,
      ratingAvg: 4.1,
      description: 'Lịch tập tăng dẻo dai và bình an.',
      publishedAt: DateTime.now().subtract(const Duration(days: 40)),
    ),

    // KINH DOANH / KINH TẾ
    Book(
      id: 'b9',
      title: 'Marketing Căn Bản',
      author: 'Lê Mark',
      category: 'Kinh doanh',
      image: 'https://picsum.photos/seed/marketing/300/400',
      price: 160000,
      salePercent: 25,
      salePrice: 120000,
      soldCount: 1000,
      ratingAvg: 4.1,
      description: 'Khái niệm & mô hình nền tảng trong marketing.',
      publishedAt: DateTime.now().subtract(const Duration(days: 90)),
    ),
    Book(
      id: 'b10',
      title: 'Tài Chính Cá Nhân Dễ Nhất',
      author: 'Võ Fin',
      category: 'Kinh doanh',
      image: 'https://picsum.photos/seed/personal-finance/300/400',
      price: 135000,
      salePercent: 0,
      salePrice: 135000,
      soldCount: 870,
      ratingAvg: 4.3,
      description: 'Quản lý chi tiêu, lập quỹ và đầu tư cơ bản.',
      publishedAt: DateTime.now().subtract(const Duration(days: 300)),
    ),
    Book(
      id: 'b11',
      title: 'Tâm Lý Học Đám Đông',
      author: 'Gustave Le Bon',
      category: 'Kinh tế - XH',
      image: 'https://picsum.photos/seed/crowd-psy/300/400',
      price: 135000,
      salePercent: 0,
      salePrice: 135000,
      soldCount: 920,
      ratingAvg: 4.5,
      description: 'Kinh điển về hành vi và tâm lý đám đông.',
      publishedAt: DateTime.now().subtract(const Duration(days: 400)),
    ),
    Book(
      id: 'b12',
      title: 'Nghệ Thuật Bán Hàng',
      author: 'Phạm Sales',
      category: 'Kinh doanh',
      image: 'https://picsum.photos/seed/sales-art/300/400',
      price: 155000,
      salePercent: 10,
      salePrice: 139500,
      soldCount: 540,
      ratingAvg: 4.0,
      description: 'Tư duy, quy trình và kịch bản chốt deal.',
      publishedAt: DateTime.now().subtract(const Duration(days: 130)),
    ),

    // VĂN HỌC
    Book(
      id: 'b13',
      title: 'Gió Thổi Qua Rặng Liễu',
      author: 'Kenneth Grahame',
      category: 'Văn học',
      image: 'https://picsum.photos/seed/willow/300/400',
      price: 99000,
      salePercent: 0,
      salePrice: 99000,
      soldCount: 730,
      ratingAvg: 4.2,
      description: 'Câu chuyện ấm áp về tình bạn.',
      publishedAt: DateTime.now().subtract(const Duration(days: 800)),
    ),
    Book(
      id: 'b14',
      title: 'Người Đua Diều',
      author: 'Khaled Hosseini',
      category: 'Văn học',
      image: 'https://picsum.photos/seed/kite/300/400',
      price: 145000,
      salePercent: 15,
      salePrice: 123250,
      soldCount: 1500,
      ratingAvg: 4.8,
      description: 'Tình bạn, lỗi lầm và chuộc tội.',
      publishedAt: DateTime.now().subtract(const Duration(days: 1200)),
    ),
    Book(
      id: 'b15',
      title: 'Biên Niên Cô Đơn',
      author: 'G. G. Márquez',
      category: 'Văn học',
      image: 'https://picsum.photos/seed/solitude/300/400',
      price: 175000,
      salePercent: 0,
      salePrice: 175000,
      soldCount: 460,
      ratingAvg: 4.6,
      description: 'Chủ nghĩa hiện thực huyền ảo kinh điển.',
      publishedAt: DateTime.now().subtract(const Duration(days: 2000)),
    ),

    // THIẾU NHI
    Book(
      id: 'b16',
      title: 'Thám Tử Nhí – Vụ Án Bánh Quy',
      author: 'Lan Nhi',
      category: 'Thiếu nhi',
      image: 'https://picsum.photos/seed/kids-detective/300/400',
      price: 65000,
      salePercent: 0,
      salePrice: 65000,
      soldCount: 390,
      ratingAvg: 4.0,
      description: 'Phiêu lưu phá án cho các bạn nhỏ.',
      publishedAt: DateTime.now().subtract(const Duration(days: 20)),
    ),
    Book(
      id: 'b17',
      title: '100 Trò Khoa Học Vui',
      author: 'Minh Khoa',
      category: 'Thiếu nhi',
      image: 'https://picsum.photos/seed/kids-science/300/400',
      price: 79000,
      salePercent: 10,
      salePrice: 71100,
      soldCount: 620,
      ratingAvg: 4.1,
      description: 'Tự làm thí nghiệm tại nhà.',
      publishedAt: DateTime.now().subtract(const Duration(days: 210)),
    ),

    // ẨM THỰC
    Book(
      id: 'b18',
      title: 'Bếp Việt Trong 30 Phút',
      author: 'Bếp Linh',
      category: 'Ẩm thực',
      image: 'https://picsum.photos/seed/viet-cook/300/400',
      price: 120000,
      salePercent: 0,
      salePrice: 120000,
      soldCount: 510,
      ratingAvg: 4.0,
      description: '40 công thức nhanh ngon.',
      publishedAt: DateTime.now().subtract(const Duration(days: 45)),
    ),
    Book(
      id: 'b19',
      title: 'Bánh Mì – Từ Bột Đến Bánh',
      author: 'Quân Bakery',
      category: 'Ẩm thực',
      image: 'https://picsum.photos/seed/bread/300/400',
      price: 135000,
      salePercent: 15,
      salePrice: 114750,
      soldCount: 300,
      ratingAvg: 4.2,
      description: 'Kỹ thuật nhào, ủ, nướng chuẩn.',
      publishedAt: DateTime.now().subtract(const Duration(days: 140)),
    ),

    // DU LỊCH
    Book(
      id: 'b20',
      title: 'Phượt Bắc – Cung Đường Hùng Vĩ',
      author: 'Thắng Lữ Hành',
      category: 'Du lịch',
      image: 'https://picsum.photos/seed/north-trip/300/400',
      price: 150000,
      salePercent: 0,
      salePrice: 150000,
      soldCount: 270,
      ratingAvg: 4.0,
      description: 'Lịch trình, chi phí, điểm check-in.',
      publishedAt: DateTime.now().subtract(const Duration(days: 320)),
    ),
    Book(
      id: 'b21',
      title: 'Sài Gòn Ăn Gì',
      author: 'Ăn Cùng Tui',
      category: 'Du lịch',
      image: 'https://picsum.photos/seed/saigon-food/300/400',
      price: 99000,
      salePercent: 5,
      salePrice: 94050,
      soldCount: 740,
      ratingAvg: 4.2,
      description: 'Bản đồ ẩm thực đường phố.',
      publishedAt: DateTime.now().subtract(const Duration(days: 180)),
    ),

    // TÂM LÝ – PHÁT TRIỂN BẢN THÂN
    Book(
      id: 'b22',
      title: 'Thói Quen Nguyên Tử',
      author: 'James Clear',
      category: 'Phát triển',
      image: 'https://picsum.photos/seed/atomic/300/400',
      price: 180000,
      salePercent: 20,
      salePrice: 144000,
      soldCount: 2000,
      ratingAvg: 4.8,
      description: 'Xây thói quen tốt bằng thay đổi nhỏ.',
      publishedAt: DateTime.now().subtract(const Duration(days: 700)),
    ),
    Book(
      id: 'b23',
      title: 'Sống Tối Giản',
      author: 'Hà Minimal',
      category: 'Phát triển',
      image: 'https://picsum.photos/seed/minimal/300/400',
      price: 115000,
      salePercent: 0,
      salePrice: 115000,
      soldCount: 520,
      ratingAvg: 4.1,
      description: 'Tối giản để sống nhẹ nhàng.',
      publishedAt: DateTime.now().subtract(const Duration(days: 260)),
    ),

    // KHOA HỌC
    Book(
      id: 'b24',
      title: 'Vũ Trụ Trong Vỏ Hạt Dẻ',
      author: 'Stephen Hawking',
      category: 'Khoa học',
      image: 'https://picsum.photos/seed/cosmos/300/400',
      price: 190000,
      salePercent: 0,
      salePrice: 190000,
      soldCount: 880,
      ratingAvg: 4.6,
      description: 'Vật lý hiện đại cho đại chúng.',
      publishedAt: DateTime.now().subtract(const Duration(days: 1500)),
    ),
    Book(
      id: 'b25',
      title: 'Hóa Học Vui',
      author: 'Đỗ Lab',
      category: 'Khoa học',
      image: 'https://picsum.photos/seed/chem/300/400',
      price: 105000,
      salePercent: 10,
      salePrice: 94500,
      soldCount: 260,
      ratingAvg: 3.9,
      description: 'Phản ứng thú vị – an toàn tại nhà.',
      publishedAt: DateTime.now().subtract(const Duration(days: 80)),
    ),

    // LỊCH SỬ
    Book(
      id: 'b26',
      title: 'Sử Việt – 12 Khúc Tráng Ca',
      author: 'Trần Sử',
      category: 'Lịch sử',
      image: 'https://picsum.photos/seed/history-vn/300/400',
      price: 150000,
      salePercent: 0,
      salePrice: 150000,
      soldCount: 330,
      ratingAvg: 4.3,
      description: 'Những cột mốc đáng nhớ của dân tộc.',
      publishedAt: DateTime.now().subtract(const Duration(days: 900)),
    ),
    Book(
      id: 'b27',
      title: 'Đế Chế La Mã',
      author: 'Marcus Hist',
      category: 'Lịch sử',
      image: 'https://picsum.photos/seed/rome/300/400',
      price: 170000,
      salePercent: 10,
      salePrice: 153000,
      soldCount: 450,
      ratingAvg: 4.2,
      description: 'Từ cộng hòa đến đế chế.',
      publishedAt: DateTime.now().subtract(const Duration(days: 1800)),
    ),

    // SỨC KHỎE
    Book(
      id: 'b28',
      title: 'Ăn Uống Khoa Học',
      author: 'Bác sĩ Thanh',
      category: 'Sức khỏe',
      image: 'https://picsum.photos/seed/health-eat/300/400',
      price: 120000,
      salePercent: 0,
      salePrice: 120000,
      soldCount: 600,
      ratingAvg: 4.0,
      description: 'Bữa ăn cân bằng cho gia đình.',
      publishedAt: DateTime.now().subtract(const Duration(days: 300)),
    ),
    Book(
      id: 'b29',
      title: 'Ngủ Ngon Mỗi Đêm',
      author: 'BS. Sleep',
      category: 'Sức khỏe',
      image: 'https://picsum.photos/seed/sleep/300/400',
      price: 99000,
      salePercent: 5,
      salePrice: 94050,
      soldCount: 710,
      ratingAvg: 4.1,
      description: 'Thói quen và môi trường ngủ lành mạnh.',
      publishedAt: DateTime.now().subtract(const Duration(days: 110)),
    ),

    // MỤC KHÁC
    Book(
      id: 'b30',
      title: 'Nhiếp Ảnh Cho Người Mới',
      author: 'Quốc Photo',
      category: 'Nghệ thuật',
      image: 'https://picsum.photos/seed/photo-begin/300/400',
      price: 145000,
      salePercent: 15,
      salePrice: 123250,
      soldCount: 340,
      ratingAvg: 4.0,
      description: 'Bố cục, ánh sáng và hậu kỳ cơ bản.',
      publishedAt: DateTime.now().subtract(const Duration(days: 75)),
      flashSaleEnd: DateTime.now().add(const Duration(hours: 4)),
    ),
  ];
  List<Book> get catalog => List.unmodifiable(_catalog);

  // ==== Reviews (in-memory) ====
  final Map<String, List<Review>> _reviews = {};
  Future<List<Review>> loadReviews(String bookId) async =>
      List<Review>.unmodifiable(_reviews[bookId] ?? const <Review>[]);
  Future<void> addReview(String bookId, Review review) async {
    _reviews.putIfAbsent(bookId, () => <Review>[]);
    _reviews[bookId]!.add(review);
  }

  // ==== Cart / Wishlist / Orders (in-memory) ====
  final List<CartItem> _cart = <CartItem>[];
  final Set<String> _wishlistIds = <String>{};
  final List<Order> _orders = <Order>[];

  Future<List<CartItem>> loadCart() async => List<CartItem>.unmodifiable(_cart);
  Future<void> saveCart(List<CartItem> items) async {
    _cart
      ..clear()
      ..addAll(items);
  }

  Future<List<String>> loadWishlistIds() async =>
      List<String>.unmodifiable(_wishlistIds);
  Future<void> saveWishlistIds(List<String> ids) async {
    _wishlistIds
      ..clear()
      ..addAll(ids);
  }

  Future<List<Order>> loadOrders() async => List<Order>.unmodifiable(_orders);
  Future<void> saveOrders(List<Order> orders) async {
    _orders
      ..clear()
      ..addAll(orders);
  }

  // ==== Image helper ====
  static Widget safeImage(String url, {BoxFit? fit}) {
    if (url.isEmpty) return const Icon(Icons.image_not_supported);
    return Image.network(
      url,
      fit: fit ?? BoxFit.cover,
      errorBuilder: (_, __, ___) => const Icon(Icons.broken_image_outlined),
    );
  }
}
