import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme.dart';
import '../models/cart_model_clean.dart';
import '../utils/currency.dart';
import '../utils/phone_validator.dart';

class CheckoutScreenClean extends StatefulWidget {
  final Map<String, dynamic> cartData;
  
  const CheckoutScreenClean({
    super.key,
    required this.cartData,
  });

  @override
  State<CheckoutScreenClean> createState() => _CheckoutScreenCleanState();
}

class _CheckoutScreenCleanState extends State<CheckoutScreenClean> {
  final _formKey = GlobalKey<FormState>();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _zipController = TextEditingController();
  final _cardController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  
  String _selectedPaymentMethod = 'card';
  bool _isProcessing = false;
  bool _saveAddress = false;
  int _currentStep = 0;

  @override
  void dispose() {
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _zipController.dispose();
    _cardController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        elevation: 0,
        title: const Text(
          'Checkout',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Expanded(
            child: Stepper(
              currentStep: _currentStep,
              onStepContinue: _isProcessing ? null : _handleStepContinue,
              onStepCancel: _handleStepCancel,
              controlsBuilder: (context, details) => _buildStepControls(details),
              steps: [
                _buildShippingStep(),
                _buildPaymentStep(),
                _buildReviewStep(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Step _buildShippingStep() {
    return Step(
      title: const Text('Shipping'),
      content: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: _nameController,
              decoration: _inputDecoration('Full Name'),
              validator: (value) {
                if (value == null || value.isEmpty) return 'Please enter your name';
                if (value.length < 3) return 'Name must be at least 3 characters';
                return null;
              },
            ),
            const SizedBox(height: 16),
            SriLankaPhoneInput(
              controller: _phoneController,
              labelText: 'Phone Number',
              hintText: 'Enter 10-digit Sri Lanka phone number',
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _addressController,
              decoration: _inputDecoration('Street Address'),
              validator: (value) {
                if (value == null || value.isEmpty) return 'Please enter your address';
                return null;
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _cityController,
                    decoration: _inputDecoration('City'),
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'City required';
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _stateController,
                    decoration: _inputDecoration('State'),
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'State required';
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _zipController,
              decoration: _inputDecoration('ZIP Code'),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) return 'ZIP code required';
                if (value.length < 5) return 'Invalid ZIP code';
                return null;
              },
            ),
            const SizedBox(height: 16),
            CheckboxListTile(
              title: const Text('Save this address for future orders'),
              value: _saveAddress,
              onChanged: (value) => setState(() => _saveAddress = value ?? false),
            ),
          ],
        ),
      ),
      isActive: _currentStep >= 0,
      state: _currentStep > 0 ? StepState.complete : StepState.indexed,
    );
  }

  Step _buildPaymentStep() {
    return Step(
      title: const Text('Payment'),
      content: Column(
        children: [
          // Payment Method Selection
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                RadioListTile<String>(
                  title: const Text('Credit/Debit Card'),
                  value: 'card',
                  groupValue: _selectedPaymentMethod,
                  onChanged: (value) => setState(() => _selectedPaymentMethod = value!),
                ),
                RadioListTile<String>(
                  title: const Text('PayPal'),
                  value: 'paypal',
                  groupValue: _selectedPaymentMethod,
                  onChanged: (value) => setState(() => _selectedPaymentMethod = value!),
                ),
                RadioListTile<String>(
                  title: const Text('Cash on Delivery'),
                  value: 'cod',
                  groupValue: _selectedPaymentMethod,
                  onChanged: (value) => setState(() => _selectedPaymentMethod = value!),
                ),
              ],
            ),
          ),
          
          if (_selectedPaymentMethod == 'card') ...[
            const SizedBox(height: 16),
            // Card Payment Form
            TextFormField(
              controller: _cardController,
              decoration: _inputDecoration('Card Number'),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) return 'Card number required';
                if (value.length < 16) return 'Invalid card number';
                return null;
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _expiryController,
                    decoration: _inputDecoration('MM/YY'),
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Expiry date required';
                      if (!RegExp(r'^(0[1-9]|1[0-2])\/\d{2}$').hasMatch(value)) {
                        return 'Invalid format (MM/YY)';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _cvvController,
                    decoration: _inputDecoration('CVV'),
                    keyboardType: TextInputType.number,
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'CVV required';
                      if (value.length < 3) return 'Invalid CVV';
                      return null;
                    },
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
      isActive: _currentStep >= 1,
      state: _currentStep > 1 ? StepState.complete : StepState.indexed,
    );
  }

  Step _buildReviewStep() {
    final subtotal = widget.cartData['subtotal'] as double;
    final tax = widget.cartData['tax'] as double;
    final shipping = widget.cartData['shipping'] as double;
    final total = widget.cartData['total'] as double;
    final items = widget.cartData['items'] as List;

    return Step(
      title: const Text('Review'),
      content: Column(
        children: [
          // Order Summary
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Order Summary',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                // Items List
                ...items.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${item['name']} (${item['quantity']})',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                      Text(
                        formatCurrency(item['price'] * item['quantity']),
                        style: const TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                )),
                const Divider(),
                const SizedBox(height: 8),
                _buildPriceRow('Subtotal', formatCurrency(subtotal)),
                _buildPriceRow('Tax', formatCurrency(tax)),
                _buildPriceRow('Shipping', formatCurrency(shipping)),
                const Divider(),
                _buildPriceRow('Total', formatCurrency(total), isTotal: true),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Shipping Address
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Shipping Address',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(_nameController.text),
                Text(_phoneController.text),
                Text(_addressController.text),
                Text('${_cityController.text}, ${_stateController.text} ${_zipController.text}'),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Payment Method
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Payment Method',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _selectedPaymentMethod == 'card' 
                      ? 'Credit/Debit Card'
                      : _selectedPaymentMethod == 'paypal'
                      ? 'PayPal'
                      : 'Cash on Delivery',
                ),
              ],
            ),
          ),
        ],
      ),
      isActive: _currentStep >= 2,
      state: StepState.indexed,
    );
  }

  Widget _buildStepControls(ControlsDetails details) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        children: [
          if (_currentStep > 0)
            TextButton(
              onPressed: details.onStepCancel,
              child: const Text('Back'),
            ),
          const Spacer(),
          ElevatedButton(
            onPressed: details.onStepContinue,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              foregroundColor: Colors.white,
            ),
            child: _isProcessing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Text(_currentStep == 2 ? 'Place Order' : 'Continue'),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppTheme.primary),
      ),
    );
  }

  void _handleStepContinue() async {
    if (_currentStep == 0) {
      if (_formKey.currentState!.validate()) {
        setState(() => _currentStep = 1);
      }
    } else if (_currentStep == 1) {
      if (_selectedPaymentMethod == 'card') {
        // Validate card details
        if (_cardController.text.isEmpty || 
            _expiryController.text.isEmpty || 
            _cvvController.text.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Please fill in all payment details'),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }
      }
      setState(() => _currentStep = 2);
    } else if (_currentStep == 2) {
      await _processOrder();
    }
  }

  void _handleStepCancel() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  Future<void> _processOrder() async {
    setState(() => _isProcessing = true);
    
    try {
      // Simulate payment processing
      await Future.delayed(const Duration(seconds: 3));
      
      if (mounted) {
        // Clear cart after successful order
        await context.read<CartModelClean>().clearCart();
        
        // Show success dialog
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            title: const Text('Order Successful!'),
            content: const Text(
              'Your order has been placed successfully. You will receive a confirmation email shortly.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Close dialog
                  Navigator.pop(context); // Go back to shop
                  Navigator.pop(context); // Go back to main
                },
                child: const Text('Continue Shopping'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Payment failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isProcessing = false);
      }
    }
  }
}
