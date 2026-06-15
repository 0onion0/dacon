import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/snap_post.dart';
import '../theme/app_theme.dart';
import '../widgets/product_tag_popup.dart';

/// 화면 2: 라이더 셋업 스냅 피드 (인스타 스타일).
class SnapFeedScreen extends StatefulWidget {
  const SnapFeedScreen({super.key});

  @override
  State<SnapFeedScreen> createState() => _SnapFeedScreenState();
}

class _SnapFeedScreenState extends State<SnapFeedScreen> {
  final List<SnapPost> _posts = MockData.snapPosts;

  void _toggleLike(SnapPost post) {
    setState(() {
      post.isLiked = !post.isLiked;
      post.likes += post.isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('라이더 스냅'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.send_outlined),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.only(bottom: 24),
        itemCount: _posts.length,
        separatorBuilder: (_, __) =>
            const Divider(height: 24, color: AppColors.surfaceLight),
        itemBuilder: (context, index) => _SnapPostCard(
          post: _posts[index],
          onLike: () => _toggleLike(_posts[index]),
        ),
      ),
    );
  }
}

class _SnapPostCard extends StatelessWidget {
  const _SnapPostCard({required this.post, required this.onLike});

  final SnapPost post;
  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),
        AspectRatio(
          aspectRatio: 4 / 5,
          child: Stack(
            children: [
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: post.imageGradient,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.snowboarding,
                      size: 96,
                      color: Colors.white.withOpacity(0.12),
                    ),
                  ),
                ),
              ),
              for (final tag in post.tags)
                Positioned(
                  left: MediaQuery.of(context).size.width * tag.x - 14,
                  top: (MediaQuery.of(context).size.width * 5 / 4) * tag.y - 14,
                  child: _ProductTagDot(tag: tag),
                ),
            ],
          ),
        ),
        _buildFooter(),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: post.accentColor.withOpacity(0.15),
              border: Border.all(color: post.accentColor, width: 1.5),
            ),
            alignment: Alignment.center,
            child: Text(
              post.userInitial,
              style: TextStyle(color: post.accentColor, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 10),
          Text(post.username, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const Spacer(),
          const Icon(Icons.more_horiz, color: AppColors.textSecondary),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: onLike,
                child: Icon(
                  post.isLiked ? Icons.favorite : Icons.favorite_border,
                  color: post.isLiked ? AppColors.neonOrange : Colors.white,
                  size: 26,
                ),
              ),
              const SizedBox(width: 14),
              const Icon(Icons.chat_bubble_outline, color: Colors.white, size: 24),
              const SizedBox(width: 14),
              const Icon(Icons.send_outlined, color: Colors.white, size: 22),
              const Spacer(),
              const Icon(Icons.bookmark_border, color: Colors.white, size: 24),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '좋아요 ${post.likes}개',
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
          ),
          const SizedBox(height: 4),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(text: '${post.username} ', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                TextSpan(text: post.caption, style: const TextStyle(color: AppColors.textSecondary)),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '태그된 제품 ${post.tags.length}개 · 점을 눌러보세요',
            style: const TextStyle(color: AppColors.neonGreen, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _ProductTagDot extends StatelessWidget {
  const _ProductTagDot({required this.tag});

  final ProductTag tag;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showProductTagPopup(context, tag),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.black.withOpacity(0.4),
          border: Border.all(color: Colors.white, width: 1.5),
        ),
        alignment: Alignment.center,
        child: Container(
          width: 8,
          height: 8,
          decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
        ),
      ),
    );
  }
}
