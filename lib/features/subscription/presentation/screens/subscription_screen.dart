import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BembaBot Premium'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFFFFC107).withAlpha(26),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.star_rounded,
                size: 44, color: Color(0xFFFFC107)),
            ),
            const SizedBox(height: 20),
            Text(
              'Unlock Premium',
              style: GoogleFonts.poppins(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF3E2723),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Get the most out of BembaBot',
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 32),
            _buildFeature(Icons.message_outlined, 'Unlimited messages',
                'No daily limits. Chat as much as you want.'),
            _buildFeature(Icons.translate, 'Full translation',
                'Translate any Bemba text to English and back.'),
            _buildFeature(Icons.speed, 'Faster responses',
                'Priority processing for premium users.'),
            _buildFeature(Icons.cloud_sync, 'Cloud sync',
                'Backup and sync your chat history.'),
            _buildFeature(Icons.support_agent, 'Priority support',
                'Get help faster when you need it.'),
            const SizedBox(height: 32),
            _buildPlanCard(
              context,
              title: 'Monthly',
              price: '\$2.99',
              period: '/month',
              features: ['All premium features', 'Cancel anytime'],
              isRecommended: false,
              onSubscribe: () => _showComingSoon(context),
            ),
            const SizedBox(height: 12),
            _buildPlanCard(
              context,
              title: 'Yearly',
              price: '\$19.99',
              period: '/year',
              features: [
                'All premium features',
                'Save 44% vs monthly',
                'Cancel anytime',
              ],
              isRecommended: true,
              onSubscribe: () => _showComingSoon(context),
            ),
            const SizedBox(height: 24),
            Text(
              '7-day free trial. Cancel anytime.',
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.grey[500],
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildFeature(IconData icon, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFF2E7D32).withAlpha(26),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF2E7D32), size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF3E2723),
                )),
                Text(desc, style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.grey[600],
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard(
    BuildContext context, {
    required String title,
    required String price,
    required String period,
    required List<String> features,
    required bool isRecommended,
    required VoidCallback onSubscribe,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isRecommended
            ? const Color(0xFFF1F8E9)
            : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isRecommended
              ? const Color(0xFF2E7D32)
              : Colors.grey[300]!,
          width: isRecommended ? 2 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            if (isRecommended)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text('BEST VALUE', style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                )),
              ),
            if (isRecommended) const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(price, style: GoogleFonts.poppins(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2E7D32),
                )),
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(period, style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[600],
                  )),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...features.map((f) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check_circle,
                    color: Color(0xFF2E7D32), size: 18),
                  const SizedBox(width: 6),
                  Text(f, style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: const Color(0xFF3E2723),
                  )),
                ],
              ),
            )),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onSubscribe,
                style: isRecommended
                    ? ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E7D32),
                      )
                    : ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF2E7D32),
                        side: const BorderSide(color: Color(0xFF2E7D32)),
                      ),
                child: Text(title),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Play Store IAP setup required. Configure products in Google Play Console first.',
          style: GoogleFonts.poppins(),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
