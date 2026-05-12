import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../theme.dart';
import '../widgets/post_card.dart';
import '../widgets/creator_card.dart';

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AfriSphere',
          style: TextStyle(fontFamily: 'Syne', fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            onPressed: () async {
              await Supabase.instance.client.auth.signOut();
            },
            icon: const Icon(Icons.logout, size: 20),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
          const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: AfrisphereTheme.p3,
              child: Text('AK', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AfrisphereTheme.pd)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stories/Creators Row
            Container(
              height: 100,
              padding: const EdgeInsets.symmetric(vertical: 12),
              color: AfrisphereTheme.p1,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildStoryItem('TK', 'Temi', AfrisphereTheme.p3),
                  _buildStoryItem('AO', 'Amara', AfrisphereTheme.a1),
                  _buildStoryItem('ZN', 'Zola', AfrisphereTheme.t1),
                  _buildStoryItem('FD', 'Fatima', AfrisphereTheme.r1),
                  _buildStoryItem('KC', 'Kwame', AfrisphereTheme.g1),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Trending Banner
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AfrisphereTheme.p1,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Trending in Kenya',
                          style: TextStyle(color: Colors.white70, fontSize: 10),
                        ),
                        const Text(
                          '#NairobiCreators',
                          style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold, fontFamily: 'Syne'),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          '840K posts · AI curated for you',
                          style: TextStyle(color: Colors.white60, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Feed Posts
                  const PostCard(
                    authorName: 'Temi Kola',
                    authorInitials: 'TK',
                    location: 'Lagos',
                    timeAgo: '2h',
                    language: 'Yoruba',
                    content: 'New beat dropping Friday — Afrobeats vibes only! Support your girl 🎵',
                    audioTitle: 'Audio preview · 0:42',
                    likes: 4200,
                    comments: 287,
                    actionLabel: 'Tip',
                  ),

                  const PostCard(
                    authorName: 'Zola Ndlovu',
                    authorInitials: 'ZN',
                    location: 'Johannesburg',
                    timeAgo: '4h',
                    language: 'Zulu',
                    content: 'Ukubukeza kwami kwezinto ze-fashion ezikhanda e-Afrikha 🧵 — Amasokisi amatsha awathengwayo enganyelwe ngezimo ze-Afrika.',
                    likes: 8700,
                    comments: 543,
                    actionLabel: 'Shop',
                    actionIcon: Icons.shopping_bag_outlined,
                  ),

                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Trending creators', style: Theme.of(context).textTheme.titleSmall),
                      TextButton(onPressed: () {}, child: const Text('View all', style: TextStyle(fontSize: 12))),
                    ],
                  ),
                  const CreatorCard(
                    name: 'Kwame Chirwa',
                    initials: 'KC',
                    location: 'Nairobi',
                    followers: '95K followers',
                  ),
                  const CreatorCard(
                    name: 'Amara Osei',
                    initials: 'AO',
                    location: 'Accra',
                    followers: '240K followers',
                    avatarColor: AfrisphereTheme.a1,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStoryItem(String initials, String name, Color color) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              color: color,
            ),
            alignment: Alignment.center,
            child: Text(
              initials,
              style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            name,
            style: const TextStyle(color: Colors.white70, fontSize: 9),
          ),
        ],
      ),
    );
  }
}
