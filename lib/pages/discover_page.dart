import 'package:flutter/material.dart';
import '../theme.dart';

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Discover Africa',
          style: TextStyle(fontFamily: 'Syne', fontWeight: FontWeight.w800),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search AfriSphere...',
                prefixIcon: const Icon(Icons.search, color: Colors.white70),
                filled: true,
                fillColor: Colors.white.withOpacity(0.15),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
                hintStyle: const TextStyle(color: Colors.white70, fontSize: 13),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(context, 'African trending now', 'View all'),
            _buildTrendingHero(
              '#AfroBeatsSeason2026',
              'Trending in Nigeria · Yoruba',
              '2.4M posts this week · Afrobeats creators dominating',
            ),
            const SizedBox(height: 24),
            _buildSectionHeader(context, 'AI content discovery', 'Settings'),
            _buildAIDiscoveryBanner(),
            const SizedBox(height: 24),
            _buildSectionHeader(context, 'Categories', null),
            const Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _CategoryChip(label: '🎵 Music', color: AfrisphereTheme.pl),
                _CategoryChip(label: '👗 Fashion', color: AfrisphereTheme.al),
                _CategoryChip(label: '🚀 Tech', color: AfrisphereTheme.tl),
                _CategoryChip(label: '🍲 Food', color: AfrisphereTheme.gl),
                _CategoryChip(label: '🎨 Art', color: AfrisphereTheme.rl),
                _CategoryChip(label: '🌍 Culture', color: AfrisphereTheme.pl),
              ],
            ),
            const SizedBox(height: 24),
            _buildSectionHeader(context, 'Hyperlocal — Near Nairobi', 'See map'),
            _buildHyperlocalItem(
              Icons.location_on_outlined,
              'Nairobi Tech Creators Meetup',
              'May 15 · iHub · 3.2km away',
              'Event',
              AfrisphereTheme.pl,
            ),
            _buildHyperlocalItem(
              Icons.storefront_outlined,
              'StyleKE — Verified seller',
              'Westlands · 1.8km · 4.9 stars',
              'Nearby',
              AfrisphereTheme.tl,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, String? action) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 16)),
          if (action != null)
            TextButton(
              onPressed: () {},
              child: Text(action, style: const TextStyle(fontSize: 12, color: AfrisphereTheme.p1)),
            ),
        ],
      ),
    );
  }

  Widget _buildTrendingHero(String hashtag, String meta, String stats) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AfrisphereTheme.p1,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(meta, style: const TextStyle(color: Colors.white70, fontSize: 10)),
          const SizedBox(height: 4),
          Text(
            hashtag,
            style: const TextStyle(
              fontFamily: 'Syne',
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(stats, style: const TextStyle(color: Colors.white60, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildAIDiscoveryBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AfrisphereTheme.pl,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AfrisphereTheme.p1.withOpacity(0.1)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome, color: AfrisphereTheme.p1, size: 16),
              SizedBox(width: 8),
              Text(
                'Recommended for you',
                style: TextStyle(color: AfrisphereTheme.p1, fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            'Based on your location (Nairobi), language (Swahili), and interests (music, tech, fashion) — curated by AfriSphere AI',
            style: TextStyle(color: AfrisphereTheme.txt2, fontSize: 12, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildHyperlocalItem(IconData icon, String title, String meta, String tag, Color tagColor) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AfrisphereTheme.bd)),
      ),
      child: Row(
        children: [
          Icon(icon, color: AfrisphereTheme.p1, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                Text(meta, style: const TextStyle(fontSize: 11, color: AfrisphereTheme.txt3)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(color: tagColor, borderRadius: BorderRadius.circular(8)),
            child: Text(tag, style: TextStyle(color: AfrisphereTheme.pd, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final Color color;

  const _CategoryChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AfrisphereTheme.bd),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AfrisphereTheme.txt1),
      ),
    );
  }
}
