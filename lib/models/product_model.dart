class ProductModel {
  final String productId;
  final String productName;
  final String categoryId;
  final String categoryName;
  final String brandId;
  final String model;
  final double sellingPrice;
  final double? originalPrice;
  final String productImage;
  final String stockStatus;
  final double rating;
  final int reviewCount;
  final String description;
  final String warrantyPeriod;
  final Map<String, String> specifications;
  final bool isBestSeller;
  final bool isRecommended;

  const ProductModel({
    required this.productId,
    required this.productName,
    required this.categoryId,
    required this.categoryName,
    required this.brandId,
    required this.model,
    required this.sellingPrice,
    this.originalPrice,
    required this.productImage,
    required this.stockStatus,
    this.rating = 4.5,
    this.reviewCount = 0,
    this.description = '',
    this.warrantyPeriod = '1 Year Official Warranty',
    this.specifications = const {},
    this.isBestSeller = false,
    this.isRecommended = true,
  });

  int? get discountPercent {
    if (originalPrice == null || originalPrice! <= sellingPrice) return null;
    return (((originalPrice! - sellingPrice) / originalPrice!) * 100).round();
  }
}