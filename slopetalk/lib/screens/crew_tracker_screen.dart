import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/crew_member.dart';
import '../providers/crew_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/mock_map.dart';
import '../widgets/walkie_chat_sheet.dart';

/// 화면 1: 크루 트래커 & 무전 채팅.
///
/// 지도 위 크루원 아바타를 탭하면 해당 크루원을 타겟으로 한
/// 무전 채팅 시트가 하단에서 슬라이딩 업된다.
class CrewTrackerScreen extends StatelessWidget {
  const CrewTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final crew = context.watch<CrewProvider>().crewMembers;

    return Scaffold(
      appBar: AppBar(
        title: const Text('크루 트래커'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppColors.neonGreen,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '${crew.length}명 접속 중',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: [
              const Positioned.fill(child: MockMapBackground()),
              Positioned(
                left: constraints.maxWidth * 0.45 - 14,
                top: constraints.maxHeight * 0.45 - 14,
                child: const _MyLocationMarker(),
              ),
              for (final member in crew)
                Positioned(
                  left: constraints.maxWidth * member.mapX - 28,
                  top: constraints.maxHeight * member.mapY - 70,
                  child: _CrewMarker(
                    member: member,
                    onTap: () => _openWalkie(context, member),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  void _openWalkie(BuildContext context, CrewMember member) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => WalkieChatSheet(member: member),
    );
  }
}

class _MyLocationMarker extends StatelessWidget {
  const _MyLocationMarker();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.neonOrange,
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: [
              BoxShadow(
                color: AppColors.neonOrange.withOpacity(0.6),
                blurRadius: 12,
                spreadRadius: 2,
              ),
            ],
          ),
          child: const Icon(Icons.navigation, color: Colors.black, size: 16),
        ),
        const SizedBox(height: 4),
        const Text(
          '나',
          style: TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _CrewMarker extends StatelessWidget {
  const _CrewMarker({required this.member, required this.onTap});

  final CrewMember member;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 현재 상태/위치 말풍선
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: member.color.withOpacity(0.6)),
            ),
            child: Text(
              member.status,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 4),
          // 원형 아바타 마커
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: member.color.withOpacity(0.15),
              border: Border.all(color: member.color, width: 2),
              boxShadow: [
                BoxShadow(
                  color: member.color.withOpacity(0.4),
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Text(
              member.initial,
              style: TextStyle(
                color: member.color,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
