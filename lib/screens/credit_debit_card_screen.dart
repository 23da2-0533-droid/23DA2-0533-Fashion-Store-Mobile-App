import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme.dart';
import '../utils/currency.dart';

class CreditDebitCardScreen extends StatefulWidget {
  const CreditDebitCardScreen({
    super.key,
    required this.totalAmountUsd,
  });

  final double totalAmountUsd;

  @override
  State<CreditDebitCardScreen> createState() => _CreditDebitCardScreenState();
}

class _CreditDebitCardScreenState extends State<CreditDebitCardScreen> {
  final _formKey = GlobalKey<FormState>();

  final _cardNumber = TextEditingController();
  final _expiry = TextEditingController();
  final _cvv = TextEditingController();
  final _name = TextEditingController();
  final _otp = TextEditingController();

  final _cardNumberFocus = FocusNode();
  final _expiryFocus = FocusNode();
  final _cvvFocus = FocusNode();
  final _nameFocus = FocusNode();
  final _otpFocus = FocusNode();

  bool _saving = false;
  bool _submitted = false;

  @override
  void dispose() {
    _cardNumber.dispose();
    _expiry.dispose();
    _cvv.dispose();
    _name.dispose();
    _otp.dispose();
    _cardNumberFocus.dispose();
    _expiryFocus.dispose();
    _cvvFocus.dispose();
    _nameFocus.dispose();
    _otpFocus.dispose();
    super.dispose();
  }

  String _digitsOnly(String s) => s.replaceAll(RegExp(r'\D'), '');

  bool _isValidExpiry(String value) {
    final s = value.trim();
    final m = RegExp(r'^(\\d{2})/(\\d{2})$').firstMatch(s);
    if (m == null) return false;
    final month = int.tryParse(m.group(1)!) ?? 0;
    final year2 = int.tryParse(m.group(2)!) ?? -1;
    if (month < 1 || month > 12 || year2 < 0) return false;

    final now = DateTime.now();
    final year = 2000 + year2;
    final exp = DateTime(year, month + 1, 0, 23, 59, 59);
    return exp.isAfter(now);
  }

  String _maskCard(String digits) {
    final entered = _digitsOnly(digits);
    if (entered.isEmpty) return '•••• •••• •••• ••••';

    // Show what user typed on the card preview, and fill the remaining slots
    // with bullets so the preview keeps a stable 16-digit layout.
    final visible = entered.length > 16 ? entered.substring(0, 16) : entered;
    final padded = visible.padRight(16, '•');
    final chars = padded.split('');
    final buf = StringBuffer();

    for (int i = 0; i < chars.length; i++) {
      if (i > 0 && i % 4 == 0) buf.write(' ');
      buf.write(chars[i]);
    }

    return buf.toString();
  }

  String _cardBrand(String digits) {
    final d = _digitsOnly(digits);
    if (d.startsWith('4')) return 'Visa';
    if (d.startsWith('5')) return 'Mastercard';
    return 'Card';
  }

  Future<void> _payNow() async {
    if (!_submitted) {
      setState(() => _submitted = true);
    }
    final valid = _formKey.currentState?.validate() ?? false;
    if (!valid) return;

    setState(() => _saving = true);
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;

    final brand = _cardBrand(_cardNumber.text);
    final masked = _maskCard(_cardNumber.text);
    final label = '$brand $masked';

    // Return selected card label back to checkout.
    Navigator.pop(context, label);
  }

  @override
  Widget build(BuildContext context) {
    final total = formatLkrFromUsd(widget.totalAmountUsd);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.onBackground),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Credit/Debit Card',
          style: TextStyle(color: AppTheme.onBackground, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + MediaQuery.of(context).viewInsets.bottom),
          child: Form(
            key: _formKey,
            autovalidateMode: _submitted ? AutovalidateMode.onUserInteraction : AutovalidateMode.disabled,
            child: Column(
              children: [
                _field(
                  controller: _cardNumber,
                  label: 'Card Number',
                  hint: '0000 0000 0000 0000',
                  keyboardType: TextInputType.number,
                  autofillHints: const [AutofillHints.creditCardNumber],
                  autofocus: true,
                  focusNode: _cardNumberFocus,
                  textInputAction: TextInputAction.next,
                  inputFormatters: [
                    _CardNumberGroupedFormatter(),
                  ],
                  onChanged: (_) => setState(() {}),
                  onFieldSubmitted: (_) => _expiryFocus.requestFocus(),
                  validator: (v) {
                    final d = _digitsOnly(v ?? '');
                    if (d.length < 12) return 'Enter a valid card number';
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _field(
                        controller: _expiry,
                        label: 'Expiry (MM/YY)',
                        hint: 'MM/YY',
                        keyboardType: TextInputType.number,
                        focusNode: _expiryFocus,
                        textInputAction: TextInputAction.next,
                        inputFormatters: [
                          _ExpiryInputFormatter(),
                        ],
                        onFieldSubmitted: (_) => _cvvFocus.requestFocus(),
                        validator: (v) {
                          final s = (v ?? '').trim();
                          if (!_isValidExpiry(s)) return 'Enter valid expiry';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _field(
                        controller: _cvv,
                        label: 'CVV',
                        hint: '123',
                        keyboardType: TextInputType.number,
                        focusNode: _cvvFocus,
                        textInputAction: TextInputAction.next,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(3),
                        ],
                        onFieldSubmitted: (_) => _nameFocus.requestFocus(),
                        validator: (v) {
                          final d = _digitsOnly(v ?? '');
                          if (d.length != 3) return 'CVV must be 3 digits';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _field(
                  controller: _name,
                  label: 'Name on Card',
                  hint: 'e.g. John Appleseed',
                  keyboardType: TextInputType.text,
                  textCapitalization: TextCapitalization.words,
                  autofillHints: const [AutofillHints.creditCardName],
                  focusNode: _nameFocus,
                  textInputAction: TextInputAction.next,
                  inputFormatters: const [],
                  onFieldSubmitted: (_) => _otpFocus.requestFocus(),
                  validator: (v) {
                    if ((v ?? '').trim().length < 2) return 'Enter name';
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                _field(
                  controller: _otp,
                  label: 'OTP',
                  hint: '6-digit OTP',
                  keyboardType: TextInputType.number,
                  focusNode: _otpFocus,
                  textInputAction: TextInputAction.done,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  onFieldSubmitted: (_) => _saving ? null : _payNow(),
                  validator: (v) {
                    final d = _digitsOnly(v ?? '');
                    if (d.length != 6) return 'OTP must be 6 digits';
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _saving ? null : _payNow,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: _saving
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                          )
                        : Text('Pay Now $total', style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required String hint,
    required TextInputType keyboardType,
    required String? Function(String?) validator,
    Widget? suffix,
    FocusNode? focusNode,
    bool autofocus = false,
    TextInputAction? textInputAction,
    List<TextInputFormatter>? inputFormatters,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onFieldSubmitted,
    TextCapitalization textCapitalization = TextCapitalization.none,
    Iterable<String>? autofillHints,
  }) {
    return TextFormField(
      controller: controller,
      enabled: true,
      readOnly: false,
      showCursor: true,
      enableInteractiveSelection: true,
      keyboardType: keyboardType,
      textCapitalization: textCapitalization,
      autofillHints: autofillHints,
      maxLines: 1,
      minLines: 1,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      cursorColor: AppTheme.primary,
      validator: validator,
      focusNode: focusNode,
      autofocus: autofocus,
      textInputAction: textInputAction,
      inputFormatters: inputFormatters,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        filled: true,
        fillColor: const Color(0xFFFFFFFF),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: TextStyle(color: Colors.grey.shade500, fontWeight: FontWeight.w500),
        labelStyle: TextStyle(color: Colors.grey.shade700, fontWeight: FontWeight.w700),
        errorStyle: const TextStyle(fontSize: 12, height: 1.1),
        counterText: '',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppTheme.primary, width: 1.4),
        ),
        suffixIcon: suffix,
        suffixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
      ),
    );
  }
}

class _ExpiryInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final limited = digits.length > 4 ? digits.substring(0, 4) : digits;

    String mm = limited.length >= 2 ? limited.substring(0, 2) : limited;
    if (mm.length == 2) {
      final month = int.tryParse(mm) ?? 0;
      if (month < 1) {
        mm = '01';
      } else if (month > 12) {
        mm = '12';
      }
    }
    final yy = limited.length > 2 ? limited.substring(2) : '';
    final formatted = yy.isEmpty ? mm : '$mm/$yy';

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
      composing: TextRange.empty,
    );
  }
}

class _CardNumberGroupedFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final limited = digits.length > 16 ? digits.substring(0, 16) : digits;
    final buf = StringBuffer();

    for (int i = 0; i < limited.length; i++) {
      if (i > 0 && i % 4 == 0) {
        buf.write(' ');
      }
      buf.write(limited[i]);
    }

    final formatted = buf.toString();
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
      composing: TextRange.empty,
    );
  }
}

