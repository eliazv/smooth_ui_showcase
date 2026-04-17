import 'package:flutter/material.dart';
import 'package:smooth_paywall/smooth_paywall.dart';

class PaywallShowcase extends StatefulWidget {
  const PaywallShowcase({super.key});

  @override
  State<PaywallShowcase> createState() => _PaywallShowcaseState();
}

class _PaywallShowcaseState extends State<PaywallShowcase> {
  String _lastAction = 'No action yet';

  static final _plans = [
    PaywallPlan(
      id: 'monthly',
      title: 'Monthly',
      priceLabel: '\$9.99',
      periodLabel: '/mo',
    ),
    PaywallPlan(
      id: 'yearly',
      title: 'Yearly',
      priceLabel: '\$79.99',
      periodLabel: '/yr',
      badge: 'Most popular',
      isRecommended: true,
    ),
    PaywallPlan(
      id: 'lifetime',
      title: 'Lifetime',
      priceLabel: '\$199.99',
      periodLabel: 'once',
    ),
  ];

  static final _features = [
    PaywallFeature(title: 'All features', icon: Icons.check_circle),
    PaywallFeature(title: 'No ads', icon: Icons.ads_click),
    PaywallFeature(title: 'Priority support', icon: Icons.support_agent),
    PaywallFeature(title: 'Cloud sync', icon: Icons.cloud_sync),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Paywall Component',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Customizable monetization paywall with multiple plan options',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 24),
          SmoothPaywall(
            title: 'Unlock Premium',
            subtitle: 'Get unlimited access to all features',
            features: _features,
            plans: _plans,
            ctaLabel: 'Subscribe Now',
            onPurchase: (plan) async {
              setState(() {
                _lastAction = 'Purchased: ${plan.title}';
              });
              return PaywallActionResult.success();
            },
            onRestore: () async {
              setState(() {
                _lastAction = 'Restore tapped';
              });
            },
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Last Action',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  _lastAction,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
