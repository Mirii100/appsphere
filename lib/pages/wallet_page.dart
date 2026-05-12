import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/wallet_balance_card.dart';

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AfriSphere Wallet',
          style: TextStyle(fontFamily: 'Syne', fontWeight: FontWeight.w800),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const WalletBalanceCard(
              balance: 'KSh 84,200',
              usdEquivalent: 'USD 652',
              trend: 'Last updated now',
            ),
            const SizedBox(height: 24),
            
            Text('Payment methods', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            _buildPaymentMethod(
              context,
              'MP',
              'M-Pesa · +254 712 xxx xxx',
              'Primary · Instant withdrawal',
              AfrisphereTheme.gl,
              AfrisphereTheme.g1,
              true,
            ),
            _buildPaymentMethod(
              context,
              'AM',
              'Airtel Money · +254 733 xxx xxx',
              'Secondary',
              AfrisphereTheme.rl,
              AfrisphereTheme.r1,
              false,
            ),
            
            const SizedBox(height: 24),
            Text('Recent transactions', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            _buildTransaction(
              Icons.arrow_downward,
              'Brand deal — Safaricom',
              'May 9 · Direct deposit',
              '+28,500',
              AfrisphereTheme.g1,
            ),
            _buildTransaction(
              Icons.monetization_on_outlined,
              'Tips — 14 supporters',
              'May 8 · Aggregated',
              '+4,500',
              AfrisphereTheme.g1,
            ),
            _buildTransaction(
              Icons.arrow_upward,
              'Withdrawal to M-Pesa',
              'May 7 · Instant',
              '−20,000',
              AfrisphereTheme.r1,
            ),
          const SizedBox(height: 24),
          Text('Cross-border payments', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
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
                const Text('Send earnings across Africa — zero extra fees', style: TextStyle(fontSize: 11, color: AfrisphereTheme.txt3)),
                const SizedBox(height: 16),
                _buildLabel('Send to'),
                _buildDropdown(['Kenya · M-Pesa', 'Nigeria · Opay', 'Ghana · MTN MoMo']),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('Amount (KSh)'),
                          _buildInput('0.00'),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('Recipient phone'),
                          _buildInput('+254...'),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.swap_horiz, size: 16),
                    label: const Text('Send money'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AfrisphereTheme.p1,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          Text('Tipping', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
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
                const Text('Monthly tips from your community', style: TextStyle(fontSize: 11, color: AfrisphereTheme.txt3)),
                const SizedBox(height: 16),
                SizedBox(
                  height: 80,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _buildTipBar(35, 'W1', AfrisphereTheme.p3),
                      _buildTipBar(50, 'W2', AfrisphereTheme.p3),
                      _buildTipBar(42, 'W3', AfrisphereTheme.p3),
                      _buildTipBar(70, 'W4', AfrisphereTheme.p1),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(fontSize: 12, color: AfrisphereTheme.txt1, fontFamily: 'Inter'),
                    children: [
                      TextSpan(text: 'Total tips May: '),
                      TextSpan(text: 'KSh 4,500', style: TextStyle(color: AfrisphereTheme.g1, fontWeight: FontWeight.bold)),
                      TextSpan(text: ' from '),
                      TextSpan(text: '47 supporters', style: TextStyle(color: AfrisphereTheme.p1, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ],
          ),
          ),
          );
          }

          Widget _buildLabel(String text) {
          return Padding(
          padding: const EdgeInsets.only(bottom: 4.0),
          child: Text(text, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AfrisphereTheme.txt2)),
          );
          }

          Widget _buildInput(String hint) {
          return TextField(
          decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(fontSize: 12, color: AfrisphereTheme.txt4),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AfrisphereTheme.bd)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AfrisphereTheme.bd)),
          ),
          );
          }

          Widget _buildDropdown(List<String> options) {
          return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AfrisphereTheme.bd),
          ),
          child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
          value: options[0],
          isExpanded: true,
          style: const TextStyle(fontSize: 12, color: AfrisphereTheme.txt1, fontFamily: 'Inter'),
          items: options.map((o) => DropdownMenuItem(value: o, child: Text(o))).toList(),
          onChanged: (_) {},
          ),
          ),
          );
          }

          Widget _buildTipBar(double height, String label, Color color) {
          return Expanded(
          child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
          Container(
          height: height,
          margin: const EdgeInsets.symmetric(horizontal: 8),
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

          Widget _buildPaymentMethod(

    BuildContext context,
    String initials,
    String title,
    String subtitle,
    Color bgColor,
    Color textColor,
    bool isActive,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AfrisphereTheme.bd)),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(
              initials,
              style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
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
          if (isActive)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AfrisphereTheme.gl,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text('Active', style: TextStyle(color: AfrisphereTheme.g1, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
        ],
      ),
    );
  }

  Widget _buildTransaction(
    IconData icon,
    String title,
    String subtitle,
    String amount,
    Color amountColor,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AfrisphereTheme.bd)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: amountColor),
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
          Text(
            amount,
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: amountColor),
          ),
        ],
      ),
    );
  }
}
