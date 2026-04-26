import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme.dart';
import 'models/cart_model.dart';
import 'models/wishlist_model.dart';
import 'models/theme_model.dart';
import 'models/currency_model.dart';
import 'screens/splash_screen_minimal.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/root_screen.dart';
import 'screens/orders_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/wishlist_screen.dart';
import 'screens/payment_methods_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/addresses_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/about_screen.dart';
import 'screens/coupons_screen.dart';
import 'screens/check_order_screen.dart';
import 'screens/credit_debit_card_screen.dart';
import 'screens/cash_on_delivery_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/change_password_screen.dart';
import 'screens/phone_number_screen.dart';
import 'screens/currency_screen.dart';
import 'screens/privacy_policy_screen.dart';
import 'screens/terms_of_service_screen.dart';
import 'screens/licenses_screen.dart';
import 'screens/support_chat_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CartModel()),
        ChangeNotifierProvider(create: (context) => WishlistModel()),
        ChangeNotifierProvider(create: (context) => ThemeModel()),
        ChangeNotifierProvider(create: (context) => CurrencyModel()),
      ],
      child: const MHFashionsApp(),
    ),
  );
}

class MHFashionsApp extends StatelessWidget {
  const MHFashionsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MH Fashions',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.themeData,
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/root': (context) => const RootScreen(),
        '/orders': (context) => const OrdersScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/wishlist': (context) => const WishlistScreen(),
        '/payment-methods': (context) => const PaymentMethodsScreen(),
        '/payment': (context) => PaymentScreen(amount: ModalRoute.of(context)!.settings.arguments as double? ?? 0),
        '/addresses': (context) => const AddressesScreen(),
        '/notifications': (context) => const NotificationsScreen(),
        '/about': (context) => const AboutScreen(),
        '/coupons': (context) => const CouponsScreen(),
        '/check-order': (context) => const CheckOrderScreen(paymentLabel: 'Cash on Delivery'),
        '/credit-debit-card': (context) => const CreditDebitCardScreen(totalAmountUsd: 299),
        '/cash-on-delivery': (context) => const CashOnDeliveryScreen(subtotalAmountUsd: 299),
        '/edit-profile': (context) => const EditProfileScreen(),
        '/change-password': (context) => const ChangePasswordScreen(),
        '/phone-number': (context) => const PhoneNumberScreen(),
        '/currency': (context) => const CurrencyScreen(),
        '/privacy-policy': (context) => const PrivacyPolicyScreen(),
        '/terms-of-service': (context) => const TermsOfServiceScreen(),
        '/licenses': (context) => const LicensesScreen(),
        '/support-chat': (context) => const SupportChatScreen(),
      },
    );
  }
}
