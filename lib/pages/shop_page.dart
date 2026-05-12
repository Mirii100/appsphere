import 'package:flutter/material.dart';
import '../theme.dart';

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AfriSphere Shop',
          style: TextStyle(fontFamily: 'Syne', fontWeight: FontWeight.w800),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Escrow Banner
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AfrisphereTheme.tl,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AfrisphereTheme.t1.withOpacity(0.2)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.shield_outlined, color: AfrisphereTheme.t1, size: 24),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Escrow protection active',
                          style: TextStyle(color: AfrisphereTheme.t1, fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                        Text(
                          'Payment held safely until delivery. Zero fraud guarantee.',
                          style: TextStyle(color: AfrisphereTheme.t1, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Text('Featured products', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.8,
              children: [
                _buildProductCard(
                  context,
                  '👗',
                  'Ankara dress set',
                  'KSh 3,500',
                  '4.9',
                  AfrisphereTheme.pl,
                ),
                _buildProductCard(
                  context,
                  '📱',
                  'Phone accessories',
                  'KSh 1,200',
                  '4.6',
                  AfrisphereTheme.al,
                ),
              ],
            ),

            const SizedBox(height: 24),
            Text('Order tracking — #ASC-29847', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AfrisphereTheme.bg1,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AfrisphereTheme.bd),
              ),
              child: Column(
                children: [
                  _buildTrackingStep('Paid to escrow — May 8', true, true),
                  _buildTrackingStep('Shipped via G4S — May 9', true, true),
                  _buildTrackingStep('Out for delivery — today', true, false),
                  _buildTrackingStep('Confirm receipt — pending', false, false),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(
    BuildContext context,
    String emoji,
    String title,
    String price,
    String rating,
    Color bgColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AfrisphereTheme.bg1,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AfrisphereTheme.bd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 80,
            width: double.infinity,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(emoji, style: const TextStyle(fontSize: 28)),
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 2),
          Row(
            children: [
              const Icon(Icons.star, color: AfrisphereTheme.a1, size: 12),
              const Icon(Icons.star, color: AfrisphereTheme.a1, size: 12),
              const Icon(Icons.star, color: AfrisphereTheme.a1, size: 12),
              const Icon(Icons.star, color: AfrisphereTheme.a1, size: 12),
              const Icon(Icons.star, color: AfrisphereTheme.a1, size: 12),
              const SizedBox(width: 4),
              Text(rating, style: const TextStyle(fontSize: 10, color: AfrisphereTheme.txt3)),
            ],
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(price, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AfrisphereTheme.p1,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                ),
                child: const Text('Buy', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingStep(String title, bool isCompleted, bool isPast) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isCompleted ? (isPast ? AfrisphereTheme.g1 : AfrisphereTheme.a1) : AfrisphereTheme.bd2,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 11,
              fontWeight: isCompleted && !isPast ? FontWeight.bold : FontWeight.normal,
              color: isCompleted ? AfrisphereTheme.txt1 : AfrisphereTheme.txt4,
            ),
          ),
        ],
      ),
    );
  }
}
