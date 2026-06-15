import 'package:flutter/material.dart';

import '../models/crew_member.dart';
import '../models/snap_post.dart';

/// 백엔드 연동 전까지 사용할 Mock 데이터 모음.
///
/// AI/Firebase 연동 시 이 클래스의 값들을 Firestore 쿼리 결과로
/// 교체하면 화면 쪽 코드는 거의 그대로 재사용할 수 있다.
class MockData {
  // ---------------------------------------------------------------------
  // 화면 1: 크루 트래커용 Mock 크루원 목록
  // ---------------------------------------------------------------------
  static final List<CrewMember> crewMembers = [
    const CrewMember(
      id: 'c1',
      name: '김보더',
      initial: '김',
      color: AppNeon.green,
      status: '펭귄 슬로프 하단',
      mapX: 0.28,
      mapY: 0.35,
    ),
    const CrewMember(
      id: 'c2',
      name: '박파우더',
      initial: '박',
      color: AppNeon.orange,
      status: '땡보딩 중 🔥',
      mapX: 0.7,
      mapY: 0.22,
    ),
    const CrewMember(
      id: 'c3',
      name: '이라이더',
      initial: '이',
      color: Color(0xFF4DA3FF),
      status: '리프트 대기 중',
      mapX: 0.5,
      mapY: 0.62,
    ),
    const CrewMember(
      id: 'c4',
      name: '최스키',
      initial: '최',
      color: Color(0xFFFF4D6A),
      status: '시즌방 휴식 🏠',
      mapX: 0.18,
      mapY: 0.8,
    ),
  ];

  // ---------------------------------------------------------------------
  // 화면 2: 라이더 스냅 피드용 Mock 게시물 목록
  // ---------------------------------------------------------------------
  static final List<SnapPost> snapPosts = [
    SnapPost(
      id: 'p1',
      username: '보더준',
      userInitial: '준',
      accentColor: AppNeon.green,
      caption: '오늘 신상 풀착 데뷔 🏂✨ 다들 어때요',
      imageGradient: const [Color(0xFF2C5364), Color(0xFF0F2027)],
      likes: 128,
      tags: const [
        ProductTag(
          x: 0.32,
          y: 0.28,
          category: 'Jacket',
          brand: '조디악',
          productName: '25/26 시즌 신상 자켓',
          price: '₩298,000',
        ),
        ProductTag(
          x: 0.55,
          y: 0.78,
          category: 'Deck',
          brand: '버턴',
          productName: 'Custom X 158',
          price: '₩890,000',
        ),
      ],
    ),
    SnapPost(
      id: 'p2',
      username: '파우더헌터',
      userInitial: '파',
      accentColor: AppNeon.orange,
      caption: '오늘 무릎까지 빠지는 파우더 ㄷㄷ 미쳤다',
      imageGradient: const [Color(0xFF1F1C2C), Color(0xFF3A3A5C)],
      likes: 256,
      tags: const [
        ProductTag(
          x: 0.5,
          y: 0.22,
          category: 'Goggle',
          brand: '오클리',
          productName: 'Flight Deck L',
          price: '₩259,000',
        ),
        ProductTag(
          x: 0.46,
          y: 0.82,
          category: 'Pants',
          brand: '아크테릭스',
          productName: 'Sabre Bib Pant',
          price: '₩650,000',
        ),
      ],
    ),
    SnapPost(
      id: 'p3',
      username: '나이트라이더',
      userInitial: '나',
      accentColor: Color(0xFF4DA3FF),
      caption: '야간보딩 인생 라이딩 🌙 오늘 컨디션 미쳤음',
      imageGradient: const [Color(0xFF0F2027), Color(0xFF203A43)],
      likes: 412,
      tags: const [
        ProductTag(
          x: 0.5,
          y: 0.18,
          category: 'Helmet',
          brand: 'POC',
          productName: 'Obex Spin',
          price: '₩220,000',
        ),
        ProductTag(
          x: 0.35,
          y: 0.85,
          category: 'Boots',
          brand: '살로몬',
          productName: 'Faction Boa',
          price: '₩310,000',
        ),
      ],
    ),
  ];
}

/// AppColors의 네온 컬러를 모델 데이터에서 const로 쓰기 위한 별칭.
class AppNeon {
  static const green = Color(0xFF39FF88);
  static const orange = Color(0xFFFF7A1A);
}
