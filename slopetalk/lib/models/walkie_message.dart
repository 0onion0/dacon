enum MessageSender { me, other }

/// 무전 채팅 타임라인에 표시되는 메시지 1건.
///
/// [durationSec]은 무전 오디오 트랙의 길이(Mock)이고,
/// [text]는 STT(음성 인식) 변환 결과 텍스트다.
class WalkieMessage {
  final String id;
  final MessageSender sender;
  final String senderName;
  final String text;
  final DateTime timestamp;
  final int durationSec;

  WalkieMessage({
    required this.id,
    required this.sender,
    required this.senderName,
    required this.text,
    required this.timestamp,
    this.durationSec = 1,
  });
}
