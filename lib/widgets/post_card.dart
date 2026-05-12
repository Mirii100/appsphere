import 'package:flutter/material.dart';
import '../theme.dart';
import 'tag_widget.dart';

class PostCard extends StatelessWidget {
  final String authorName;
  final String authorInitials;
  final String location;
  final String timeAgo;
  final String language;
  final String content;
  final String? audioTitle;
  final List<Widget>? mediaPlaceholders;
  final int likes;
  final int comments;
  final String? actionLabel;
  final IconData? actionIcon;

  const PostCard({
    super.key,
    required this.authorName,
    required this.authorInitials,
    required this.location,
    required this.timeAgo,
    required this.language,
    required this.content,
    this.audioTitle,
    this.mediaPlaceholders,
    required this.likes,
    required this.comments,
    this.actionLabel,
    this.actionIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: AfrisphereTheme.p1,
                  child: Text(
                    authorInitials,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        authorName,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 13),
                      ),
                      Text(
                        '$location · $timeAgo · $language',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 11),
                      ),
                    ],
                  ),
                ),
                const TagWidget(text: 'Creator', type: TagType.primary),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              content,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: 13,
                    height: 1.6,
                    color: AfrisphereTheme.txt2,
                  ),
            ),
            if (audioTitle != null) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AfrisphereTheme.pl,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.play_arrow, color: AfrisphereTheme.p1, size: 20),
                    const SizedBox(width: 6),
                    Text(
                      audioTitle!,
                      style: const TextStyle(
                        color: AfrisphereTheme.p1,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (mediaPlaceholders != null) ...[
              const SizedBox(height: 10),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                mainAxisSpacing: 4,
                crossAxisSpacing: 4,
                childAspectRatio: 1.5,
                children: mediaPlaceholders!,
              ),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                _buildAction(Icons.favorite_border, likes.toString()),
                const SizedBox(width: 16),
                _buildAction(Icons.chat_bubble_outline, comments.toString()),
                const SizedBox(width: 16),
                _buildAction(Icons.share_outlined, 'Share'),
                const Spacer(),
                if (actionLabel != null)
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(actionIcon ?? Icons.monetization_on_outlined, size: 16),
                    label: Text(actionLabel!),
                    style: TextButton.styleFrom(
                      foregroundColor: AfrisphereTheme.a1,
                      textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAction(IconData icon, String label) {
    return InkWell(
      onTap: () {},
      child: Row(
        children: [
          Icon(icon, size: 16, color: AfrisphereTheme.txt3),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(color: AfrisphereTheme.txt3, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
