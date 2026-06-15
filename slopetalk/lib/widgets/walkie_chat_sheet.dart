import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../models/crew_member.dart';
import '../models/walkie_message.dart';
import '../providers/crew_provider.dart';
import '../theme/app_theme.dart';

/// 특정 크루원을 지정해 주고받는 무전 채팅 시트.
///
/// 하단의 마이크 버튼을 길게 누르면(Hold to Talk) "녹음 중..." 상태가 되고,
/// 손을 떼면 Mock STT 텍스트가 타임라인에 추가된다.
/// 잠시 후 [CrewProvider]가 상대방의 Mock 답장도 자동으로 추가한다.
class WalkieChatSheet extends StatefulWidget {
  const WalkieChatSheet({super.key, required this.member});

  final CrewMember member;

  @override
  State<WalkieChatSheet> createState() => _WalkieChatSheetState();
}

class _WalkieChatSheetState extends State<WalkieChatSheet> {
  bool _isRecording = false;
  int _mockIndex = 0;
  final ScrollController _scrollController = ScrollController();

  static const List<String> _mockSttResults = [
    '나 지금 리프트 내림, 글로 갈게',
    '여기 라인 진짜 좋은데 빨리 와',
    '잠깐 쉬었다가 다음 코스로 이동하자',
    '사진 찍어줄 사람~ 여기로 모여',
  ];

  void _startRecording() => setState(() => _isRecording = true);

  void _stopRecording() {
    if (!_isRecording) return;
    setState(() => _isRecording = false);

    final text = _mockSttResults[_mockIndex % _mockSttResults.length];
    _mockIndex++;

    context.read<CrewProvider>().sendVoiceMessage(widget.member.id, text);

    Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
    Future.delayed(const Duration(milliseconds: 1600), _scrollToBottom);
  }

  void _scrollToBottom() {
    if (!_scrollController.hasClients) return;
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent + 100,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final messages = context.watch<CrewProvider>().messagesFor(widget.member.id);

    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      builder: (context, sheetScrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              _buildHandle(),
              _buildHeader(context),
              const Divider(height: 1),
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16),
                  itemCount: messages.length,
                  itemBuilder: (context, index) => _MessageBubble(
                    message: messages[index],
                    memberColor: widget.member.color,
                  ),
                ),
              ),
              _buildMicArea(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHandle() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 12, 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.member.color.withOpacity(0.15),
              border: Border.all(color: widget.member.color, width: 1.5),
            ),
            alignment: Alignment.center,
            child: Text(
              widget.member.initial,
              style: TextStyle(
                color: widget.member.color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '지정 상대: ${widget.member.name} 님과의 무전',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  widget.member.status,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, color: AppColors.textSecondary),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  Widget _buildMicArea() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: _isRecording
                  ? Row(
                      key: const ValueKey('recording'),
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        _PulsingDot(),
                        SizedBox(width: 8),
                        Text(
                          '녹음 중... 손을 떼면 전송됩니다',
                          style: TextStyle(
                            color: AppColors.neonOrange,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    )
                  : const SizedBox(
                      key: ValueKey('idle'),
                      height: 18,
                      child: Center(
                        child: Text(
                          '마이크를 길게 눌러 무전 보내기',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onLongPressStart: (_) => _startRecording(),
              onLongPressEnd: (_) => _stopRecording(),
              onLongPressCancel: _stopRecording,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: _isRecording ? 88 : 72,
                height: _isRecording ? 88 : 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _isRecording ? AppColors.neonOrange : AppColors.neonGreen,
                  boxShadow: [
                    BoxShadow(
                      color: (_isRecording ? AppColors.neonOrange : AppColors.neonGreen)
                          .withOpacity(0.5),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.mic,
                  color: Colors.black,
                  size: _isRecording ? 40 : 32,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PulsingDot extends StatelessWidget {
  const _PulsingDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(
        color: AppColors.neonOrange,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message, required this.memberColor});

  final WalkieMessage message;
  final Color memberColor;

  @override
  Widget build(BuildContext context) {
    final isMe = message.sender == MessageSender.me;
    final accent = isMe ? AppColors.neonGreen : memberColor;

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: accent.withOpacity(0.4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  isMe ? '나' : message.senderName,
                  style: TextStyle(
                    color: accent,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(Icons.graphic_eq, color: accent, size: 14),
                const SizedBox(width: 4),
                Text(
                  '${message.durationSec}″',
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 11),
                ),
                const Spacer(),
                Text(
                  DateFormat('HH:mm').format(message.timestamp),
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 10),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(message.text, style: const TextStyle(color: Colors.white, fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
