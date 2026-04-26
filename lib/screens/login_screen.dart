import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../theme.dart';
import '../services/google_sign_in_service.dart';
import '../utils/mobile_responsive.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _customerNameController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _customerNameController.dispose();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(MobileResponsive.getAutoPadding(context, 20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: MobileResponsive.getAutoSpacing(context, 20)),
                
                // Logo and App Name
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: MobileResponsive.getAutoSize(context, 80),
                        height: MobileResponsive.getAutoSize(context, 80),
                        decoration: BoxDecoration(
                          color: AppTheme.primary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            'MH',
                            style: TextStyle(
                              fontSize: MobileResponsive.getAutoSize(context, 32),
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: MobileResponsive.getAutoSpacing(context, 12)),
                      Text(
                        'MH FASHION',
                        style: TextStyle(
                          fontSize: MobileResponsive.getMobileFontSize(context, 24),
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primary,
                        ),
                      ),
                      SizedBox(height: MobileResponsive.getAutoSpacing(context, 8)),
                      Text(
                        'Welcome Back!',
                        style: TextStyle(
                          fontSize: MobileResponsive.getMobileFontSize(context, 16),
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                
                SizedBox(height: MobileResponsive.getAutoSpacing(context, 40)),
                
                // Customer name field
                Row(
                  children: [
                    Text(
                      'Customer Name',
                      style: TextStyle(
                        fontSize: MobileResponsive.getMobileFontSize(context, 13),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.person_outline,
                      size: MobileResponsive.getMobileIconSize(context, 12),
                      color: Colors.grey,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _customerNameController,
                  decoration: InputDecoration(
                    hintText: 'Enter your customer name',
                    prefixIcon: Icon(
                      Icons.person,
                      color: AppTheme.secondary,
                      size: MobileResponsive.getMobileIconSize(context, 20),
                    ),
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
                  ),
                ),
                const SizedBox(height: 20),
                
                // Email field
                Row(
                  children: [
                    Text(
                      'Email Address',
                      style: TextStyle(
                        fontSize: MobileResponsive.getMobileFontSize(context, 13),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.email_outlined,
                      size: MobileResponsive.getMobileIconSize(context, 12),
                      color: Colors.grey,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    hintText: 'Enter your email address',
                    prefixIcon: Icon(
                      Icons.email_outlined,
                      color: AppTheme.secondary,
                      size: MobileResponsive.getMobileIconSize(context, 20),
                    ),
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
                  ),
                ),
                const SizedBox(height: 20),
                
                // Password field
                Row(
                  children: [
                    Text(
                      'Password',
                      style: TextStyle(
                        fontSize: MobileResponsive.getMobileFontSize(context, 13),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.lock_outline,
                      size: MobileResponsive.getMobileIconSize(context, 12),
                      color: Colors.grey,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    hintText: 'Enter your secure password',
                    prefixIcon: Icon(
                      Icons.lock_outline,
                      color: AppTheme.secondary,
                      size: MobileResponsive.getMobileIconSize(context, 20),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword ? Icons.visibility_off : Icons.visibility,
                        color: AppTheme.secondary,
                        size: MobileResponsive.getMobileIconSize(context, 20),
                      ),
                      onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                    ),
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
                      borderSide: BorderSide(color: AppTheme.primary, width: 2),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  ),
                ),
                const SizedBox(height: 16),
                
                // Login button
                SizedBox(
                  width: double.infinity,
                  height: MobileResponsive.getMobileButtonHeight(context, baseHeight: 50),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/root');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 2,
                    ),
                    child: Text(
                      'Sign In',
                      style: TextStyle(
                        fontSize: MobileResponsive.getMobileFontSize(context, 16),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Forgot password
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Reset Password'),
                          content: const Text('No worries! We\'ll send you a password reset link to your registered email/phone. Check your inbox!'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx),
                              child: const Text('OK'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: AppTheme.primary,
                        fontSize: MobileResponsive.getMobileFontSize(context, 14),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Social login divider
                Row(
                  children: [
                    Expanded(child: Divider(color: Colors.grey.shade300)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Or continue with',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: MobileResponsive.getMobileFontSize(context, 13),
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: Colors.grey.shade300)),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Social login buttons
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: MobileResponsive.getMobileButtonHeight(context, baseHeight: 40),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppTheme.primary, width: 1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: OutlinedButton.icon(
                          onPressed: _isLoading ? null : _handleGoogleSignIn,
                          icon: _isLoading
                              ? SizedBox(
                                  width: MobileResponsive.getMobileIconSize(context, 18),
                                  height: MobileResponsive.getMobileIconSize(context, 18),
                                  child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.primary),
                                )
                              : Image.asset(
                                  'assets/Google logo.jpeg',
                                  width: MobileResponsive.getMobileIconSize(context, 18),
                                  height: MobileResponsive.getMobileIconSize(context, 18),
                                ),
                          label: Text(_isLoading ? 'Signing in...' : 'Google', style: TextStyle(color: AppTheme.primary, fontSize: MobileResponsive.getMobileFontSize(context, 14), fontWeight: FontWeight.w500)),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                            backgroundColor: Colors.white,
                            side: BorderSide.none,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                            shadowColor: Colors.transparent,
                            elevation: 0,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        height: MobileResponsive.getMobileButtonHeight(context, baseHeight: 40),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppTheme.primary, width: 1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: OutlinedButton.icon(
                          onPressed: () => Navigator.pushReplacementNamed(context, '/root'),
                          icon: Image.asset(
                            'assets/Facebook logo.png',
                            width: MobileResponsive.getMobileIconSize(context, 18),
                            height: MobileResponsive.getMobileIconSize(context, 18),
                          ),
                          label: Text('Facebook', style: TextStyle(color: AppTheme.primary, fontSize: MobileResponsive.getMobileFontSize(context, 14), fontWeight: FontWeight.w500)),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                            backgroundColor: Colors.white,
                            side: BorderSide.none,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                            shadowColor: Colors.transparent,
                            elevation: 0,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                
                // Sign up link
                Center(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account? ",
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: MobileResponsive.getMobileFontSize(context, 14),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacementNamed(context, '/signup');
                          },
                          child: Text(
                            'Sign Up',
                            style: TextStyle(
                              color: AppTheme.primary,
                              fontSize: MobileResponsive.getMobileFontSize(context, 14),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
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
}
