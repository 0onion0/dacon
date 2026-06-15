import 'package:flutter/material.dart';

/// 스냅 이미지 위에 오버레이되는 제품 태그 포인트.
///
/// [x], [y]는 이미지 영역 내 상대 위치(0.0 ~ 1.0)다.
class ProductTag {
  final double x;
  final double y;
  final String category;
  final String brand;
  final String productName;
  final String price;

  const ProductTag({
    required this.x,
    required this.y,
    required this.category,
    required this.brand,
    required this.productName,
    required this.price,
  });
}

/// 라이더 스냅 피드의 게시물 1건 (Mock).
class SnapPost {
  final String id;
  final String username;
  final String userInitial;
  final Color accentColor;
  final String caption;
  final List<Color> imageGradient;
  final List<ProductTag> tags;
  int likes;
  bool isLiked;

  SnapPost({
    required this.id,
    required this.username,
    required this.userInitial,
    required this.accentColor,
    required this.caption,
    required this.imageGradient,
    required this.tags,
    required this.likes,
    this.isLiked = false,
  });
}
