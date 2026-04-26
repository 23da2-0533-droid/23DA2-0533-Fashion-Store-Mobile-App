import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../theme.dart';
import '../services/google_sign_in_service.dart';
import '../utils/mobile_responsive.dart';

class FacebookLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill;

    // Official Facebook "f" logo design with blue color
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Draw Facebook "f" shape with official blue color
    paint.color = Color(0xFF1877F2); // Official Facebook blue
    
    final path = Path();
    
    // Main vertical stem of "f"
    path.moveTo(center.dx - radius * 0.6, center.dy - radius * 0.8);
    path.lineTo(center.dx - radius * 0.6, center.dy + radius * 0.6);
    path.lineTo(center.dx - radius * 0.2, center.dy + radius * 0.6);
    path.lineTo(center.dx + radius * 0.2, center.dy + radius * 0.6);
    path.lineTo(center.dx + radius * 0.2, center.dy + radius * 0.2);
    path.lineTo(center.dx - radius * 0.2, center.dy + radius * 0.2);
    path.lineTo(center.dx - radius * 0.2, center.dy - radius * 0.2);
    path.lineTo(center.dx + radius * 0.4, center.dy - radius * 0.2);
    path.lineTo(center.dx + radius * 0.4, center.dy - radius * 0.6);
    path.lineTo(center.dx - radius * 0.2, center.dy - radius * 0.6);
    path.lineTo(center.dx - radius * 0.2, center.dy - radius * 0.8);
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill;

    // Official Google "G" logo design with 4 colors
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Draw the Google G shape with official colors
    final path = Path();
    
    // Blue part (main body)
    paint.color = Color(0xFF4285F4);
    path.moveTo(center.dx - radius * 0.8, center.dy - radius * 0.8);
    path.quadraticBezierTo(
      center.dx - radius, center.dy - radius * 0.8,
      center.dx - radius, center.dy - radius * 0.4,
    );
    path.quadraticBezierTo(
      center.dx - radius, center.dy,
      center.dx - radius * 0.4, center.dy + radius * 0.8,
    );
    path.lineTo(center.dx + radius * 0.2, center.dy + radius * 0.8);
    path.quadraticBezierTo(
      center.dx + radius * 0.6, center.dy + radius * 0.8,
      center.dx + radius * 0.8, center.dy + radius * 0.4,
    );
    path.quadraticBezierTo(
      center.dx + radius, center.dy,
      center.dx + radius * 0.8, center.dy - radius * 0.4,
    );
    path.quadraticBezierTo(
      center.dx + radius * 0.8, center.dy - radius * 0.8,
      center.dx + radius * 0.4, center.dy - radius,
    );
    path.lineTo(center.dx - radius * 0.4, center.dy - radius);
    path.quadraticBezierTo(
      center.dx - radius * 0.8, center.dy - radius,
      center.dx - radius * 0.8, center.dy - radius * 0.8,
    );
    canvas.drawPath(path, paint);
    
    // Red part (top curve)
    paint.color = Color(0xFFEA4335);
    path.reset();
    path.moveTo(center.dx + radius * 0.4, center.dy - radius);
    path.quadraticBezierTo(
      center.dx + radius * 0.8, center.dy - radius,
      center.dx + radius, center.dy - radius * 0.8,
    );
    path.quadraticBezierTo(
      center.dx + radius, center.dy - radius * 0.4,
      center.dx + radius, center.dy,
    );
    path.quadraticBezierTo(
      center.dx + radius, center.dy + radius * 0.4,
      center.dx + radius * 0.8, center.dy + radius * 0.8,
    );
    path.quadraticBezierTo(
      center.dx + radius * 0.6, center.dy + radius * 0.8,
      center.dx + radius * 0.2, center.dy + radius * 0.8,
    );
    path.lineTo(center.dx - radius * 0.4, center.dy + radius * 0.8);
    path.quadraticBezierTo(
      center.dx - radius * 0.8, center.dy + radius * 0.8,
      center.dx - radius * 0.8, center.dy + radius * 0.4,
    );
    path.quadraticBezierTo(
      center.dx - radius * 0.8, center.dy,
      center.dx - radius * 0.4, center.dy - radius,
    );
    path.lineTo(center.dx + radius * 0.4, center.dy - radius);
    canvas.drawPath(path, paint);
    
    // Yellow part (middle section)
    paint.color = Color(0xFFFBBC05);
    path.reset();
    path.moveTo(center.dx - radius * 0.4, center.dy + radius * 0.8);
    path.lineTo(center.dx + radius * 0.2, center.dy + radius * 0.8);
    path.quadraticBezierTo(
      center.dx + radius * 0.6, center.dy + radius * 0.8,
      center.dx + radius * 0.8, center.dy + radius * 0.4,
    );
    path.quadraticBezierTo(
      center.dx + radius * 0.8, center.dy,
      center.dx + radius * 0.4, center.dy,
    );
    path.lineTo(center.dx - radius * 0.4, center.dy);
    path.quadraticBezierTo(
      center.dx - radius * 0.8, center.dy,
      center.dx - radius * 0.8, center.dy + radius * 0.4,
    );
    path.quadraticBezierTo(
      center.dx - radius * 0.8, center.dy + radius * 0.8,
      center.dx - radius * 0.4, center.dy + radius * 0.8,
    );
    canvas.drawPath(path, paint);
    
    // Green part (bottom section)
    paint.color = Color(0xFF34A853);
    path.reset();
    path.moveTo(center.dx - radius * 0.4, center.dy);
    path.lineTo(center.dx + radius * 0.4, center.dy);
    path.quadraticBezierTo(
      center.dx + radius * 0.8, center.dy,
      center.dx + radius * 0.8, center.dy + radius * 0.4,
    );
    path.quadraticBezierTo(
      center.dx + radius * 0.8, center.dy + radius * 0.8,
      center.dx + radius * 0.4, center.dy + radius * 0.8,
    );
    path.lineTo(center.dx - radius * 0.4, center.dy + radius * 0.8);
    path.quadraticBezierTo(
      center.dx - radius * 0.8, center.dy + radius * 0.8,
      center.dx - radius * 0.8, center.dy + radius * 0.4,
    );
    path.quadraticBezierTo(
      center.dx - radius * 0.8, center.dy,
      center.dx - radius * 0.4, center.dy,
    );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscurePassword = true;
  bool _agreeTerms = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _handleGoogleSignIn() async {
    setState(() => _isLoading = true);
    
    try {
      final user = await GoogleSignInService.signInWithGoogle();
      if (user != null) {
        // Successfully signed in
        Navigator.pushReplacementNamed(context, '/root');
      } else {
        // Sign-in failed or was cancelled
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Google Sign-In cancelled or failed'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $error'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  String? _validateEmail() {
    final email = _emailController.text.trim();
    if (email.isEmpty) return 'Email is required';
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,}$').hasMatch(email)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  String? _validatePassword() {
    final password = _passwordController.text;
    if (password.isEmpty) return 'Password is required';
    if (password.length < 8) return 'Password must be at least 8 characters';
    if (!RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]').hasMatch(password)) {
      return 'Password must contain uppercase, lowercase, number, and special character';
    }
    return null;
  }

  void _signup() {
    if (!_formKey.currentState!.validate()) return;
    if (!_agreeTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please agree to the Terms & Conditions')),
      );
      return;
    }
    Navigator.pushReplacementNamed(context, '/root');
  }

  InputDecoration _inputDecor(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: AppTheme.secondary, size: 20),
      filled: true,
      fillColor: Colors.grey.shade50,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppTheme.primary, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.onBackground),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: MobileResponsive.getMobilePadding(context, 24)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create Account',
                style: TextStyle(
                  fontSize: MobileResponsive.getMobileFontSize(context, 26),
                  fontWeight: FontWeight.bold,
                  color: AppTheme.onBackground,
                ),
              ),
              SizedBox(height: MobileResponsive.getMobileSpacing(context, 6)),
              Text(
                'Join our fashion family! Start your amazing shopping journey today',
                style: TextStyle(
                  fontSize: MobileResponsive.getMobileFontSize(context, 14),
                  color: Colors.grey.shade500,
                ),
              ),
              const SizedBox(height: 30),

              Row(
                children: [
                  Text(
                    'Full Name',
                    style: TextStyle(
                      fontSize: MobileResponsive.getMobileFontSize(context, 13),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Tooltip(
                    message: 'Enter your real name for personalized experience',
                    child: const Icon(Icons.info_outline, size: 12, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(controller: _nameController, decoration: _inputDecor('Enter your full name', Icons.person_outline)),

              const SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    'Email / Phone',
                    style: TextStyle(
                      fontSize: MobileResponsive.getMobileFontSize(context, 13),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Tooltip(
                    message: 'We\'ll use this to contact you about orders',
                    child: const Icon(Icons.info_outline, size: 12, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(controller: _emailController, decoration: _inputDecor('Enter your email', Icons.email_outlined)),
              const SizedBox(height: 16),
              TextField(controller: _passwordController, obscureText: !_obscurePassword, decoration: _inputDecor('Create password', Icons.lock_outline)),
              const SizedBox(height: 16),
              TextField(controller: _confirmController, obscureText: !_obscurePassword, decoration: _inputDecor('Confirm password', Icons.lock_outline)),
              const SizedBox(height: 20),
              Row(
                children: [
                  Checkbox(
                    value: _agreeTerms,
                    onChanged: (value) => setState(() => _agreeTerms = value ?? false),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        // TODO: Open terms and conditions
                      },
                      child: Text('I agree to the Terms & Conditions', style: TextStyle(color: AppTheme.primary, fontSize: 12)),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
              Row(
                children: [
                  const Text('Password', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                  const SizedBox(width: 4),
                  Tooltip(
                    message: 'Use 8+ characters with letters and numbers',
                    child: const Icon(Icons.security, size: 12, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: _inputDecor('Create a strong password', Icons.lock_outline).copyWith(
                  suffixIcon: IconButton(
                    icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility, color: AppTheme.secondary, size: 20),
                    onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              Row(
                children: [
                  const Text('Confirm Password', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                  const SizedBox(width: 4),
                  Tooltip(
                    message: 'Make sure it matches your password',
                    child: const Icon(Icons.info_outline, size: 12, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _confirmController,
                obscureText: true,
                decoration: _inputDecor('Confirm your password', Icons.lock_outline),
              ),

              const SizedBox(height: 20),
              Row(
                children: [
                  Checkbox(
                    value: _agreeTerms,
                    onChanged: (v) => setState(() => _agreeTerms = v ?? false),
                    activeColor: AppTheme.primary,
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _agreeTerms = !_agreeTerms),
                      child: RichText(
                        text: TextSpan(
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                          children: const [
                            TextSpan(text: 'I agree to the '),
                            TextSpan(
                              text: 'Terms of Service',
                              style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold),
                            ),
                            TextSpan(text: ' and '),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushReplacementNamed(context, '/root'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('SIGN UP', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1)),
                ),
              ),
              const SizedBox(height: 24),

              // Social login divider
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey.shade300)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text('OR', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                  ),
                  Expanded(child: Divider(color: Colors.grey.shade300)),
                ],
              ),
              const SizedBox(height: 20),

              // Social login
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppTheme.primary, width: 1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: OutlinedButton.icon(
                        onPressed: _isLoading ? null : _handleGoogleSignIn,
                        icon: _isLoading
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.primary),
                              )
                            : Container(
                                width: 18,
                                height: 18,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(2),
                                  child: Image.asset(
                                    'assets/Google logo.jpeg',
                                    width: 18,
                                    height: 18,
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported_outlined, color: Colors.grey),
                                  ),
                                ),
                              ),
                        label: Text(_isLoading ? 'Signing in...' : 'Google', style: TextStyle(color: AppTheme.primary, fontSize: 14, fontWeight: FontWeight.w500)),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          backgroundColor: Colors.white,
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          shadowColor: Colors.transparent,
                          elevation: 0,
                          minimumSize: Size(double.infinity, 40),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppTheme.primary, width: 1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: OutlinedButton.icon(
                        onPressed: () => Navigator.pushReplacementNamed(context, '/root'),
                        icon: Container(
                          width: 18,
                          height: 18,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(2),
                            child: Image.asset(
                              'assets/Facebook logo.png',
                              width: 18,
                              height: 18,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported_outlined, color: Colors.grey),
                            ),
                          ),
                        ),
                        label: const Text('Facebook', style: TextStyle(color: AppTheme.primary, fontSize: 14, fontWeight: FontWeight.w500)),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          backgroundColor: Colors.white,
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          shadowColor: Colors.transparent,
                          elevation: 0,
                          minimumSize: Size(double.infinity, 40),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Already part of our family? ', style: TextStyle(color: Colors.grey.shade600)),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text('Log In', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
