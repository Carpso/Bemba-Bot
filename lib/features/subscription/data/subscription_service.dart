import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SubscriptionService {
  final InAppPurchase _iap = InAppPurchase.instance;
  final SupabaseClient _supabase = Supabase.instance.client;

  static const String premiumMonthlyId = 'bembabot_premium_monthly';
  static const String premiumYearlyId = 'bembabot_premium_yearly';

  Stream<List<PurchaseDetails>> get purchaseStream => _iap.purchaseStream;

  Future<bool> isAvailable() async {
    return await _iap.isAvailable();
  }

  Future<List<ProductDetails>> getProducts() async {
    const ids = {premiumMonthlyId, premiumYearlyId};
    final response = await _iap.queryProductDetails(ids);
    return response.productDetails;
  }

  Future<void> purchaseProduct(ProductDetails product) async {
    final purchaseParam = PurchaseParam(productDetails: product);
    await _iap.buyNonConsumable(purchaseParam: purchaseParam);
  }

  Future<void> restorePurchases() async {
    await _iap.restorePurchases();
  }

  Future<void> verifyAndUpdateSubscription({
    required String userId,
    required String productId,
    required String purchaseToken,
    required String platform,
  }) async {
    await _supabase.from('subscriptions').upsert({
      'user_id': userId,
      'product_id': productId,
      'platform': platform,
      'purchase_token': purchaseToken,
      'purchase_time': DateTime.now().toIso8601String(),
      'active': true,
    });

    await _supabase.from('user_profiles').upsert({
      'user_id': userId,
      'subscription_tier': 'premium',
    });
  }

  Future<bool> isSubscriptionActive(String userId) async {
    final result = await _supabase
        .rpc('check_subscription_active', params: {'p_user_id': userId});
    return result == true;
  }

  Future<void> handlePurchase(PurchaseDetails purchase) async {
    if (purchase.status == PurchaseStatus.purchased ||
        purchase.status == PurchaseStatus.restored) {
      try {
        for (final product in purchase.verificationData.serverVerificationData
            as List<dynamic>) {
          await verifyAndUpdateSubscription(
            userId: _supabase.auth.currentUser!.id,
            productId: purchase.productID,
            purchaseToken: product['purchaseToken'] ?? '',
            platform: 'android',
          );
        }
      } catch (e) {
        debugPrint('Purchase verification failed: $e');
      }
    }

    if (purchase.pendingCompletePurchase) {
      await _iap.completePurchase(purchase);
    }
  }
}
