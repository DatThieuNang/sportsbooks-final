// lib/domain/entities/entities.dart

class Book {
  final String id, title, author, category, image;
  final int price, salePrice; // UI dùng int
  final int salePercent, soldCount;
  final double ratingAvg; // UI có xếp hạng TB
  final String description; // UI đọc description
  final DateTime? publishedAt, flashSaleEnd;

  const Book({
    required this.id,
    required this.title,
    this.author = '',
    this.category = 'Tất cả',
    this.image = '',
    required this.price,
    int? salePrice,
    this.salePercent = 0,
    this.soldCount = 0,
    this.ratingAvg = 0.0,
    this.description = '',
    this.publishedAt,
    this.flashSaleEnd,
  }) : salePrice = salePrice ?? price;
}

class CartItem {
  final Book book;
  final int qty;
  const CartItem({required this.book, required this.qty});

  CartItem copyWith({Book? book, int? qty}) =>
      CartItem(book: book ?? this.book, qty: qty ?? this.qty);
}

class Review {
  final int rating;
  final String text;
  final DateTime createdAt;
  const Review({
    required this.rating,
    required this.text,
    required this.createdAt,
  });
}

/// Địa chỉ người nhận
class Address {
  final String fullName;
  final String phone;

  /// Địa chỉ chính 1 dòng (ví dụ: "12 Nguyễn Trãi, P.X, Q.Y")
  final String addressLine;

  /// Các phần chi tiết – CHO PHÉP BỎ TRỐNG để tránh lỗi truyền tham số
  final String? city;
  final String? district;
  final String? ward;

  const Address({
    required this.fullName,
    required this.phone,
    required this.addressLine,
    this.city,
    this.district,
    this.ward,
  });

  /// Giữ tương thích với code cũ (UI có thể đang gọi .line1)
  String get line1 => addressLine;

  /// Chuỗi địa chỉ đầy đủ gộp từ các phần
  String get address => [
        addressLine,
        if ((ward ?? '').trim().isNotEmpty) ward,
        if ((district ?? '').trim().isNotEmpty) district,
        if ((city ?? '').trim().isNotEmpty) city,
      ]
          .where((e) => (e ?? '').trim().isNotEmpty)
          .map((e) => e!.trim())
          .join(', ');
}

class Order {
  final String id;
  final List<CartItem> items;
  final DateTime createdAt;
  final String method; // 'COD' / 'MoMo' / 'VNPay' (tuỳ bạn)
  final int total; // UI dùng int

  const Order({
    required this.id,
    required this.items,
    required this.createdAt,
    this.method = "COD",
    required this.total,
  });
}
