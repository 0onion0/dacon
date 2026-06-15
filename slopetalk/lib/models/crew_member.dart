import 'package:flutter/material.dart';

/// 크루원 1명의 정보 (Mock).
///
/// [mapX], [mapY]는 지도 영역 내 상대 위치(0.0 ~ 1.0)이며,
/// 실제 좌표(위도/경도) 연동 시 이 두 필드를 교체하면 된다.
class CrewMember {
  final String id;
  final String name;
  final String initial;
  final Color color;
  final String status;
  final double mapX;
  final double mapY;

  const CrewMember({
    required this.id,
    required this.name,
    required this.initial,
    required this.color,
    required this.status,
    required this.mapX,
    required this.mapY,
  });
}
