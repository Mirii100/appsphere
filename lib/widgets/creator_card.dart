import 'package:flutter/material.dart';
import '../theme.dart';

class CreatorCard extends StatelessWidget {
  final String name;
  final String initials;
  final String location;
  final String followers;
  final bool isFollowing;
  final Color avatarColor;

  const CreatorCard({
    super.key,
    required this.name,
    required this.initials,
    required this.location,
    required this.followers,
    this.isFollowing = false,
    this.avatarColor = AfrisphereTheme.p1,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AfrisphereTheme.bg1,
        border: Border.all(color: AfrisphereTheme.bd),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: avatarColor,
            child: Text(
              initials,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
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
                  name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 13),
                ),
                Text(
                  '$location · $followers',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 11),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: isFollowing ? Colors.transparent : AfrisphereTheme.p1,
              foregroundColor: isFollowing ? AfrisphereTheme.p1 : Colors.white,
              elevation: 0,
              side: isFollowing ? const BorderSide(color: AfrisphereTheme.p1) : null,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              isFollowing ? 'Following' : 'Follow',
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
