import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/tag_widget.dart';

class SafetyPage extends StatelessWidget {
  const SafetyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Safety & Moderation',
          style: TextStyle(fontFamily: 'Syne', fontWeight: FontWeight.w800),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'AI toxicity detection · African language moderation',
              style: TextStyle(color: AfrisphereTheme.txt3, fontSize: 12),
            ),
            const SizedBox(height: 16),
            
            // Stats Row
            Row(
              children: [
                _buildStatItem('Content reviewed', '14,820', AfrisphereTheme.txt1),
                const SizedBox(width: 10),
                _buildStatItem('Harmful removed', '127', AfrisphereTheme.r1),
              ],
            ),
            const SizedBox(height: 24),
            
            Text('AI moderation queue', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            _buildModerationItem(
              'HATE SPEECH · Yoruba',
              '98% confidence',
              'Flagged post contains tribal slur targeting Igbo community. Context: political discussion thread.',
              AfrisphereTheme.rl,
              AfrisphereTheme.r1,
            ),
            _buildModerationItem(
              'CYBERBULLYING · Swahili',
              '84% confidence',
              'Repeated targeted harassment of user @nasrin_ke in comments.',
              AfrisphereTheme.al,
              AfrisphereTheme.ad,
            ),
            
            const SizedBox(height: 24),
            Text('Language AI support', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            const Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                TagWidget(text: 'Swahili'),
                TagWidget(text: 'Yoruba'),
                TagWidget(text: 'Hausa'),
                TagWidget(text: 'Zulu'),
                TagWidget(text: 'Kikuyu'),
                TagWidget(text: 'Luo'),
                TagWidget(text: 'Amharic'),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Real-time translation, AI captions, speech-to-text, and toxicity detection across all supported languages.',
              style: TextStyle(fontSize: 12, color: AfrisphereTheme.txt2, height: 1.5),
            ),
            const SizedBox(height: 24),
            Text('Wellness communities', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AfrisphereTheme.pl,
                border: Border.all(color: AfrisphereTheme.p1.withOpacity(0.2)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.favorite, color: AfrisphereTheme.p1, size: 18),
                      SizedBox(width: 8),
                      Text('Anonymous wellness spaces', style: TextStyle(color: AfrisphereTheme.p1, fontWeight: FontWeight.bold, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Safe, anonymous communities with AI-assisted moderation. Professional referral pathways integrated.',
                    style: TextStyle(fontSize: 12, color: AfrisphereTheme.txt2, height: 1.5),
                  ),
                  const SizedBox(height: 16),
                  _buildWellnessItem(Icons.people_outline, 'Youth mental health', '2.4K members · AI moderated'),
                  _buildWellnessItem(Icons.favorite_border, 'Creator burnout support', '890 members · Safe space'),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AfrisphereTheme.p1,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text('Join safely', style: TextStyle(fontSize: 12)),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            Text('Digital identity', style: Theme.of(context).textTheme.titleLarge),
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
                  _buildIdentityRow(Icons.badge_outlined, 'Identity verified', 'National ID + phone + liveness check', 'Verified', AfrisphereTheme.g1),
                  _buildIdentityRow(Icons.star_outline, 'Reputation profile', '148 transactions · 4.9 rating', '4.9★', AfrisphereTheme.txt1),
                  _buildIdentityRow(Icons.lock_outline, 'Privacy controls', 'Data usage · Content visibility', 'Manage', AfrisphereTheme.p1, isLast: true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWellnessItem(IconData icon, String title, String meta) {
    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AfrisphereTheme.bg1,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: AfrisphereTheme.p1, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                Text(meta, style: const TextStyle(fontSize: 11, color: AfrisphereTheme.txt3)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIdentityRow(IconData icon, String title, String subtitle, String status, Color statusColor, {bool isLast = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: isLast ? null : const Border(bottom: BorderSide(color: AfrisphereTheme.bd)),
      ),
      child: Row(
        children: [
          Icon(icon, color: statusColor, size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                Text(subtitle, style: const TextStyle(fontSize: 11, color: AfrisphereTheme.txt3)),
              ],
            ),
          ),
          if (status == 'Verified')
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(color: AfrisphereTheme.gl, borderRadius: BorderRadius.circular(10)),
              child: Text(status, style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold)),
            )
          else if (status == 'Manage')
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: statusColor,
                side: BorderSide(color: AfrisphereTheme.bd),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(status, style: const TextStyle(fontSize: 11)),
            )
          else
            Text(status, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: statusColor)),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color valueColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AfrisphereTheme.bg1,
          border: Border.all(color: AfrisphereTheme.bd),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: AfrisphereTheme.txt3, fontSize: 10)),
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
          ],
        ),
      ),
    );
  }

  Widget _buildModerationItem(String tag, String confidence, String content, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AfrisphereTheme.bg1,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AfrisphereTheme.bd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(8)),
                child: Text(tag, style: TextStyle(color: textColor, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 8),
              Text(confidence, style: const TextStyle(color: AfrisphereTheme.txt4, fontSize: 10)),
            ],
          ),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(fontSize: 12, color: AfrisphereTheme.txt2)),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildButton('Remove', AfrisphereTheme.r1, Icons.delete_outline),
              const SizedBox(width: 8),
              _buildButton('Review', AfrisphereTheme.p1, Icons.visibility_outlined),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildButton(String label, Color color, IconData icon) {
    return Expanded(
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: Icon(icon, size: 14),
        label: Text(label, style: const TextStyle(fontSize: 11)),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
      ),
    );
  }
}
