import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SriLankaPhoneValidator {
  // Sri Lanka phone number patterns
  static const String sriLankaPattern = r'^(?:0|94)?[1-9]\d{8}$';
  static const String tenDigitPattern = r'^[1-9]\d{8}$';
  static const String withZeroPattern = r'^0[1-9]\d{8}$';
  static const String withCountryCodePattern = r'^94[1-9]\d{8}$';
  
  // Mobile operator prefixes in Sri Lanka
  static const List<String> mobilePrefixes = [
    '70', '71', '72', '75', '76', '77', '78', // Mobile prefixes
  ];
  
  static const List<String> landlinePrefixes = [
    '11', // Colombo
    '21', // Kalutara
    '31', // Gampaha
    '32', // Negombo
    '33', // Kurunegala
    '34', // Puttalam
    '35', // Anuradhapura
    '36', // Polonnaruwa
    '37', // Trincomalee
    '41', // Kandy
    '45', // Nuwara Eliya
    '47', // Badulla
    '51', // Matale
    '52', // Hambantota
    '54', // Monaragala
    '55', // Ratnapura
    '57', // Kegalle
    '63', // Jaffna
    '65', // Kilinochchi
    '66', // Mannar
    '67', // Vavuniya
    '68', // Mullaitivu
    '81', // Ampara
    '91', // Batticaloa
  ];

  // Validate Sri Lanka phone number (10 digits)
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    
    // Remove spaces and common separators
    String cleanNumber = value.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    
    // Check if it's exactly 10 digits
    if (!RegExp(tenDigitPattern).hasMatch(cleanNumber)) {
      return 'Please enter a valid 10-digit Sri Lanka phone number';
    }
    
    // Check if it starts with valid prefix
    final prefix = cleanNumber.substring(0, 2);
    if (!mobilePrefixes.contains(prefix) && !landlinePrefixes.contains(prefix)) {
      return 'Invalid phone number prefix';
    }
    
    return null;
  }

  // Format phone number for display
  static String formatPhoneNumber(String phoneNumber) {
    String cleanNumber = phoneNumber.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    
    if (cleanNumber.length == 10) {
      return '${cleanNumber.substring(0, 3)} ${cleanNumber.substring(3, 6)} ${cleanNumber.substring(6)}';
    }
    
    return phoneNumber;
  }

  // Check if mobile number
  static bool isMobileNumber(String phoneNumber) {
    String cleanNumber = phoneNumber.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    if (cleanNumber.length == 10) {
      final prefix = cleanNumber.substring(0, 2);
      return mobilePrefixes.contains(prefix);
    }
    return false;
  }

  // Check if landline number
  static bool isLandlineNumber(String phoneNumber) {
    String cleanNumber = phoneNumber.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    if (cleanNumber.length == 10) {
      final prefix = cleanNumber.substring(0, 2);
      return landlinePrefixes.contains(prefix);
    }
    return false;
  }

  // Get operator name
  static String? getOperatorName(String phoneNumber) {
    String cleanNumber = phoneNumber.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    if (cleanNumber.length == 10) {
      final prefix = cleanNumber.substring(0, 2);
      
      switch (prefix) {
        case '71':
          return 'Dialog';
        case '70':
        case '72':
          return 'Mobitel';
        case '77':
          return 'Etisalat';
        case '76':
          return 'Hutch';
        case '75':
          return 'Airtel';
        case '78':
          return 'Lanka Bell';
        default:
          return null;
      }
    }
    return null;
  }

  // Get area name for landline
  static String? getAreaName(String phoneNumber) {
    String cleanNumber = phoneNumber.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    if (cleanNumber.length == 10) {
      final prefix = cleanNumber.substring(0, 2);
      
      switch (prefix) {
        case '11':
          return 'Colombo';
        case '21':
          return 'Kalutara';
        case '31':
          return 'Gampaha';
        case '32':
          return 'Negombo';
        case '33':
          return 'Kurunegala';
        case '34':
          return 'Puttalam';
        case '35':
          return 'Anuradhapura';
        case '36':
          return 'Polonnaruwa';
        case '37':
          return 'Trincomalee';
        case '41':
          return 'Kandy';
        case '45':
          return 'Nuwara Eliya';
        case '47':
          return 'Badulla';
        case '51':
          return 'Matale';
        case '52':
          return 'Hambantota';
        case '54':
          return 'Monaragala';
        case '55':
          return 'Ratnapura';
        case '57':
          return 'Kegalle';
        case '63':
          return 'Jaffna';
        case '65':
          return 'Kilinochchi';
        case '66':
          return 'Mannar';
        case '67':
          return 'Vavuniya';
        case '68':
          return 'Mullaitivu';
        case '81':
          return 'Ampara';
        case '91':
          return 'Batticaloa';
        default:
          return null;
      }
    }
    return null;
  }
}

// Phone number input widget
class SriLankaPhoneInput extends StatefulWidget {
  final TextEditingController controller;
  final String? labelText;
  final String? hintText;
  final bool enabled;
  final Function(String)? onChanged;
  final Function(String?)? onSaved;
  final String? Function(String?)? validator;

  const SriLankaPhoneInput({
    super.key,
    required this.controller,
    this.labelText,
    this.hintText,
    this.enabled = true,
    this.onChanged,
    this.onSaved,
    this.validator,
  });

  @override
  State<SriLankaPhoneInput> createState() => _SriLankaPhoneInputState();
}

class _SriLankaPhoneInputState extends State<SriLankaPhoneInput> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      enabled: widget.enabled,
      keyboardType: TextInputType.phone,
      maxLength: 10,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
      decoration: InputDecoration(
        labelText: widget.labelText ?? 'Phone Number',
        hintText: widget.hintText ?? 'Enter 10-digit phone number',
        prefixIcon: const Icon(Icons.phone),
        counterText: '',
        border: const OutlineInputBorder(),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue.shade600),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
        ),
      ),
      validator: widget.validator ?? SriLankaPhoneValidator.validatePhoneNumber,
      onChanged: (value) {
        // Format as user types
        if (value.isNotEmpty) {
          String formatted = SriLankaPhoneValidator.formatPhoneNumber(value);
          widget.controller.selection = TextSelection.fromPosition(
            TextPosition(offset: widget.controller.text.length),
          );
        }
        widget.onChanged?.call(value);
      },
      onSaved: widget.onSaved,
    );
  }
}
