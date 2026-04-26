import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_model.dart';
import '../theme.dart';
import 'check_order_screen.dart';
import '../utils/currency.dart';
import 'credit_debit_card_screen.dart';
import 'cash_on_delivery_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key, this.initialStep = 0});

  /// Used by "Buy Now" to jump directly into Payment, etc.
  /// 0 = Address, 1 = Payment, 2 = Confirm
  final int initialStep;

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _currentStep = 0;
  String _selectedPayment = 'COD';
  String _selectedPaymentLabel = 'Cash on Delivery';
  final _addressFormKey = GlobalKey<FormState>();
  AutovalidateMode _addressAutovalidate = AutovalidateMode.disabled;

  final _fullName = TextEditingController();
  final _phone = TextEditingController();
  final _address1 = TextEditingController();
  final _address2 = TextEditingController();
  final _city = TextEditingController();
  final _postalCode = TextEditingController();

  String _deliveryMethod = 'Standard';

  double get _subtotalUsd => context.read<CartModel>().subtotal;

  static Color _tint(Color c, double opacity) {
    return c.withValues(alpha: opacity.clamp(0.0, 1.0));
  }

  Future<void> _openCardDetailsAndContinue() async {
    final subtotalUsd = _subtotalUsd;
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CreditDebitCardScreen(totalAmountUsd: subtotalUsd)),
    );
    if (!mounted) return;
    if (result is String && result.isNotEmpty) {
      setState(() {
        _selectedPaymentLabel = result;
        _currentStep = 2;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _currentStep = widget.initialStep.clamp(0, 2);
    if (_currentStep >= 1) {
      // Ensure the stepper UI matches the opened step.
      // Also prevents showing Payment with step 1 highlighted after hot reload.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        setState(() {});
      });
    }
  }

  @override
  void dispose() {
    _fullName.dispose();
    _phone.dispose();
    _address1.dispose();
    _address2.dispose();
    _city.dispose();
    _postalCode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text('Checkout', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  if (_currentStep == 0) _buildAddressStep(),
                  if (_currentStep == 1) _buildPaymentStep(),
                  if (_currentStep == 2) _buildReviewStep(),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: _tint(Colors.black, 0.06), blurRadius: 6, offset: const Offset(0, -2))],
        ),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _onBottomCta,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
              ),
              child: Text(
                _currentStep == 0
                    ? 'ORDER CONFIRM'
                    : _currentStep == 1
                        ? 'PLACE ORDER'
                        : 'Place Order',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 0.2),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onBottomCta() async {
    if (_currentStep == 0) {
      final ok = _addressFormKey.currentState?.validate() ?? false;
      if (!ok) {
        setState(() => _addressAutovalidate = AutovalidateMode.always);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please fill required address fields'),
            behavior: SnackBarBehavior.floating,
          ),
        );
        return;
      }
      setState(() => _currentStep = 1);
      return;
    }

    if (_currentStep == 1) {
      // If user chose Card, take them to card screen now (then continue to Confirm).
      if (_selectedPayment == 'Card' || _selectedPayment == 'Online') {
        await _openCardDetailsAndContinue();
        return;
      }

      setState(() => _currentStep = 2);
      return;
    }

    // Step 2: place order -> route based on payment method
    // Card payment details were collected in step 1.

    // Ensure payment method is selected
    if (_selectedPayment.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a payment method'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (_selectedPayment == 'COD') {
      final subtotalUsd = _subtotalUsd;
      await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => CashOnDeliveryScreen(subtotalAmountUsd: subtotalUsd)),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => CheckOrderScreen(paymentLabel: _selectedPaymentLabel)),
    );
  }

  Widget _buildStep(int step, String label) {
    final isActive = _currentStep >= step;
    return Column(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: isActive ? AppTheme.primary : Colors.grey.shade300,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: isActive && _currentStep > step
                ? const Icon(Icons.check, color: Colors.white, size: 16)
                : Text('${step + 1}', style: TextStyle(color: isActive ? Colors.white : Colors.grey.shade600, fontSize: 12, fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 10, color: isActive ? AppTheme.primary : Colors.grey.shade500)),
      ],
    );
  }

  Widget _buildStepLine(int step) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.only(bottom: 16),
        color: _currentStep > step ? AppTheme.primary : Colors.grey.shade300,
      ),
    );
  }

  Widget _buildPaymentOption(
    String value,
    String label,
    IconData icon, {
    VoidCallback? onTapOverride,
  }) {
    final selected = _selectedPayment == value;
    final onTap = onTapOverride ?? () => setState(() => _selectedPayment = value);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            curve: Curves.easeOut,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: selected ? _tint(AppTheme.primary, 0.06) : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: selected ? AppTheme.primary : Colors.grey.shade300,
                width: selected ? 1.6 : 1,
              ),
            ),
            child: Row(
              children: [
                Icon(icon, color: selected ? AppTheme.primary : AppTheme.secondary, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                      color: selected ? AppTheme.onBackground : AppTheme.onSurfaceVariant,
                    ),
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 140),
                  curve: Curves.easeOut,
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected ? AppTheme.primary : Colors.grey.shade500,
                      width: selected ? 6 : 2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
          Text(value, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: valueColor)),
        ],
      ),
    );
  }

  Widget _buildAddressStep() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Form(
        key: _addressFormKey,
        autovalidateMode: _addressAutovalidate,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Delivery Address', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _input(
              label: 'Full Name',
              icon: Icons.person_outline,
              controller: _fullName,
              keyboardType: TextInputType.name,
              validator: (v) => (v ?? '').trim().isEmpty ? 'Enter full name' : null,
              hintText: 'Enter full name',
            ),
            const SizedBox(height: 10),
            _input(
              label: 'Phone Number',
              icon: Icons.call_outlined,
              controller: _phone,
              keyboardType: TextInputType.phone,
              validator: (v) => (v ?? '').trim().length < 8 ? 'Enter phone number' : null,
              hintText: 'Enter phone number',
            ),
            const SizedBox(height: 10),
            _input(
              label: 'Address Line 1',
              icon: Icons.home_outlined,
              controller: _address1,
              keyboardType: TextInputType.streetAddress,
              validator: (v) => (v ?? '').trim().isEmpty ? 'Enter address' : null,
              hintText: 'Enter address',
            ),
            const SizedBox(height: 10),
            _input(
              label: 'Address Line 2 (Optional)',
              icon: Icons.apartment_outlined,
              controller: _address2,
              keyboardType: TextInputType.streetAddress,
              validator: (_) => null,
              hintText: 'Apartment, suite, etc.',
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _input(
                    label: 'City',
                    icon: Icons.location_city_outlined,
                    controller: _city,
                    keyboardType: TextInputType.text,
                    validator: (v) {
    final city = (v ?? '').trim();
    if (city.isEmpty) return 'City is required';
    if (city.length < 2) return 'City must be at least 2 characters';
    if (!RegExp(r'^[a-zA-Z\s]*$').hasMatch(city)) return 'City can only contain letters and spaces';
    return null;
  },
                    hintText: 'Enter city',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _input(
                    label: 'Postal Code',
                    icon: Icons.markunread_mailbox_outlined,
                    controller: _postalCode,
                    keyboardType: TextInputType.number,
                    validator: (v) => (v ?? '').trim().isEmpty ? 'Enter postal code' : null,
                    hintText: 'e.g. 12345',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Delivery Method', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            _deliveryOption('Standard', '3-5 days'),
            _deliveryOption('Express', '1-2 days'),
          ],
        ),
      ),
    );
  }

  Widget _deliveryOption(String value, String sub) {
    final selected = _deliveryMethod == value;
    return GestureDetector(
      onTap: () => setState(() => _deliveryMethod = value),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? _tint(AppTheme.primary, 0.06) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: selected ? AppTheme.primary : Colors.grey.shade300, width: selected ? 1.6 : 1),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 2),
                  Text(sub, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                ],
              ),
            ),
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
              color: selected ? AppTheme.primary : Colors.grey.shade500,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentStep() {
    return Column(
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.location_on, color: AppTheme.primary, size: 18),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text('Shipping Address', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                  ),
                  TextButton(
                    onPressed: () => setState(() => _currentStep = 0),
                    child: const Text('Change', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(_fullName.text.trim().isEmpty ? '—' : _fullName.text.trim(), style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(_phone.text.trim().isEmpty ? '—' : _phone.text.trim(), style: TextStyle(color: Colors.grey.shade600)),
              const SizedBox(height: 4),
              Text(
                '${_address1.text.trim()}\n${_city.text.trim()} ${_postalCode.text.trim()}',
                style: TextStyle(color: Colors.grey.shade600, height: 1.3),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.payment, color: AppTheme.primary, size: 18),
                  SizedBox(width: 8),
                  Text('Payment Method', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                ],
              ),
              const SizedBox(height: 12),
              _buildPaymentOption(
                'COD',
                'Cash on Delivery',
                Icons.money,
                onTapOverride: () {
                  final missingAddress = _fullName.text.trim().isEmpty ||
                      _phone.text.trim().isEmpty ||
                      _address1.text.trim().isEmpty ||
                      _city.text.trim().isEmpty ||
                      _postalCode.text.trim().isEmpty;

                  setState(() {
                    _selectedPayment = 'COD';
                    _selectedPaymentLabel = 'Cash on Delivery';
                    if (missingAddress) {
                      _currentStep = 0; // go to Delivery Address page
                      _addressAutovalidate = AutovalidateMode.disabled;
                    }
                  });

                  if (missingAddress) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please enter delivery address first'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                },
              ),
              _buildPaymentOption(
                'Card',
                'Credit / Debit Card',
                Icons.credit_card,
                onTapOverride: () {
                  setState(() {
                    _selectedPayment = 'Card';
                    _selectedPaymentLabel = 'Credit / Debit Card';
                  });
                  // Open card details immediately for better UX.
                  _openCardDetailsAndContinue();
                },
              ),
              _buildPaymentOption(
                'Wallet',
                'MH Wallet',
                Icons.account_balance_wallet,
                onTapOverride: () {
                  setState(() {
                    _selectedPayment = 'Wallet';
                    _selectedPaymentLabel = 'MH Wallet';
                  });
                },
              ),
              _buildPaymentOption(
                'Online',
                'Online Payment',
                Icons.language,
                onTapOverride: () {
                  setState(() {
                    _selectedPayment = 'Online';
                    _selectedPaymentLabel = 'Online Payment';
                  });
                  // Online payments use the same card-details flow.
                  _openCardDetailsAndContinue();
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              const Icon(Icons.local_offer, color: AppTheme.primary, size: 18),
              const SizedBox(width: 8),
              const Expanded(child: Text('Apply Voucher Code', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700))),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/coupons'),
                child: const Text('Select', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReviewStep() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Confirm', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _buildSummaryRow('Subtotal', formatLkrFromUsd(_subtotalUsd)),
          _buildSummaryRow('Shipping', _deliveryMethod, valueColor: AppTheme.onBackground),
          _buildSummaryRow('Payment', _selectedPaymentLabel, valueColor: AppTheme.onBackground),
          const Divider(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Amount', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text(formatLkrFromUsd(_subtotalUsd), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primary)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _input({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    required TextInputType keyboardType,
    required String? Function(String?) validator,
    FloatingLabelBehavior floatingLabelBehavior = FloatingLabelBehavior.always,
    String? hintText,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: floatingLabelBehavior,
        hintText: hintText,
        prefixIcon: Icon(icon, color: AppTheme.primary),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey.shade300)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey.shade300)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppTheme.primary, width: 1.4)),
      ),
    );
  }
}
