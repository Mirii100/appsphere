import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/tag_widget.dart';

class StudioPage extends StatelessWidget {
  const StudioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Creator Studio',
          style: TextStyle(fontFamily: 'Syne', fontWeight: FontWeight.w800),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Amara Kibe · Content creator · Nairobi',
              style: TextStyle(color: AfrisphereTheme.txt3, fontSize: 12),
            ),
            const SizedBox(height: 16),
            
            // Stats Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.5,
              children: [
                _buildStatCard('Total earnings', 'KSh 84,200', '+34% vs April', AfrisphereTheme.g1),
                _buildStatCard('Followers', '47.2K', '+820 this week', AfrisphereTheme.p1),
                _buildStatCard('Content views', '1.2M', 'Top: Nairobi lifestyle', AfrisphereTheme.p1),
                _buildStatCard('Brand matches', '3', 'New AI matches today', AfrisphereTheme.a1),
              ],
            ),
            
            const SizedBox(height: 24),
            Text('Earnings breakdown', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AfrisphereTheme.bg1,
                border: Border.all(color: AfrisphereTheme.bd),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildEarningsRow('M-Pesa direct payouts', 'KSh 42,000'),
                  _buildEarningsRow('Sponsorship fees', 'KSh 28,500'),
                  _buildEarningsRow('Subscriptions', 'KSh 9,200'),
                  _buildEarningsRow('Tips received', 'KSh 4,500', isLast: true),
                ],
              ),
            ),

            const SizedBox(height: 24),
            _buildSectionHeader(context, 'Audience analytics', null),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AfrisphereTheme.bg1,
                border: Border.all(color: AfrisphereTheme.bd),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Top audience regions', style: TextStyle(color: AfrisphereTheme.txt3, fontSize: 12)),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 100,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _buildBar(90, 'Kenya', AfrisphereTheme.p1),
                        _buildBar(65, 'Nigeria', AfrisphereTheme.p3),
                        _buildBar(52, 'SA', AfrisphereTheme.p3),
                        _buildBar(38, 'Ghana', AfrisphereTheme.p3),
                        _buildBar(28, 'Uganda', AfrisphereTheme.p3),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Text('Top languages:', style: TextStyle(fontSize: 11, color: AfrisphereTheme.txt3)),
                      TagWidget(text: 'Swahili 38%', type: TagType.primary),
                      TagWidget(text: 'English 29%', type: TagType.accent),
                      TagWidget(text: 'Yoruba 18%', type: TagType.success),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            _buildSectionHeader(context, 'Local sponsorship marketplace', 'Browse'),
            _buildSponsorshipItem(
              'KE',
              'KenyaBreweries — Active campaign',
              'Up to KSh 80K · Food/drink creators',
              'Apply',
              AfrisphereTheme.al,
              AfrisphereTheme.ad,
            ),
            _buildSponsorshipItem(
              'JU',
              'Jumia Kenya — Creator deal',
              'Up to KSh 45K · E-commerce review',
              'Matched',
              AfrisphereTheme.tl,
              AfrisphereTheme.t1,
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

  Widget _buildEarningsRow(String label, String amount, {bool isLast = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        border: isLast ? null : const Border(bottom: BorderSide(color: AfrisphereTheme.bd)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: AfrisphereTheme.txt2)),
          Text(amount, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AfrisphereTheme.g1)),
        ],
      ),
    );
  }

  Widget _buildBar(double height, String label, Color color) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            height: height,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 9, color: AfrisphereTheme.txt4)),
        ],
      ),
    );
  }

  Widget _buildSponsorshipItem(String initials, String title, String meta, String tag, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AfrisphereTheme.bg1,
        border: Border.all(color: AfrisphereTheme.bd),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(initials, style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 11)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                Text(meta, style: const TextStyle(fontSize: 11, color: AfrisphereTheme.txt3)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(8)),
            child: Text(tag, style: TextStyle(color: textColor, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, String subtext, Color valueColor) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AfrisphereTheme.bg1,
        border: Border.all(color: AfrisphereTheme.bd),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: AfrisphereTheme.txt3, fontSize: 10, fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Syne',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(subtext, style: TextStyle(color: valueColor, fontSize: 10)),
        ],
      ),
    );
  }
}
