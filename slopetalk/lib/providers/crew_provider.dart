import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/crew_member.dart';
import '../models/walkie_message.dart';

/// 크루원 목록 및 크루원별 무전 채팅 타임라인을 관리하는 상태.
///
/// Firebase 연동 시 [crewMembers]는 실시간 위치 컬렉션 구독으로,
/// [_messages]는 채팅방(crewId 기준) 컬렉션 구독으로 교체될 수 있다.
class CrewProvider extends ChangeNotifier {
  final List<CrewMember> crewMembers = MockData.crewMembers;

  final Map<String, List<WalkieMessage>> _messages = {};

  CrewProvider() {
    for (final member in crewMembers) {
      _messages[member.id] = [
        WalkieMessage(
          id: '${member.id}_seed',
          sender: MessageSender.other,
          senderName: member.name,
          text: '오늘 컨디션 진짜 좋다 ㅋㅋ 같이 라이딩 가자',
          timestamp: DateTime.now().subtract(const Duration(minutes: 12)),
          durationSec: 3,
        ),
      ];
    }
  }

  /// 특정 크루원과의 무전 채팅 타임라인.
  List<WalkieMessage> messagesFor(String crewId) =>
      List.unmodifiable(_messages[crewId] ?? const []);

  static const List<String> _autoReplies = [
    '오케이 거기서 보자!',
    '나 5분컷 가능 ㄱㄱ',
    '어 잠깐만 장비 좀 챙기고',
    '리프트 줄 좀 긴데 먼저 가있어',
    '콜! 영상 찍어줄게',
  ];

  /// "Hold to Talk" 종료 시 호출.
  /// 1) 내가 보낸 무전(STT 텍스트)을 타임라인에 추가하고
  /// 2) 잠시 후 상대방의 Mock 답장을 자동으로 추가한다.
  void sendVoiceMessage(String crewId, String sttText) {
    final messages = _messages.putIfAbsent(crewId, () => []);

    messages.add(
      WalkieMessage(
        id: 'me_${DateTime.now().microsecondsSinceEpoch}',
        sender: MessageSender.me,
        senderName: '나',
        text: sttText,
        timestamp: DateTime.now(),
        durationSec: (sttText.length / 6).ceil().clamp(1, 8),
      ),
    );
    notifyListeners();

    final member = crewMembers.firstWhere((m) => m.id == crewId);
    final reply = _autoReplies[DateTime.now().millisecond % _autoReplies.length];

    Future.delayed(const Duration(milliseconds: 1400), () {
      messages.add(
        WalkieMessage(
          id: '${crewId}_${DateTime.now().microsecondsSinceEpoch}',
          sender: MessageSender.other,
          senderName: member.name,
          text: reply,
          timestamp: DateTime.now(),
          durationSec: (reply.length / 6).ceil().clamp(1, 8),
        ),
      );
      notifyListeners();
    });
  }
}
