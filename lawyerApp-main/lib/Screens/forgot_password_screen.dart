import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF031442),
      body: Stack(
        children: [
          // Main Title
          const Positioned(
            left: 21,
            top: 77,
            child: Text(
              'Forgot Password',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                fontSize: 24,
                height: 1.33,
                color: Colors.white,
              ),
            ),
          ),

          // Subtitle
          const Positioned(
            left: 21,
            top: 111,
            child: Text(
              'Send an Email To Recover Your Account.',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
                fontSize: 12,
                height: 1.33,
                color: Colors.white,
              ),
            ),
          ),

          // Email Field with Icon and Gradient Border
          Positioned(
            left: 32,
            top: 178,
            child: Container(
              width: 312,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13.803),
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFD600), Color(0xFFFC3832)],
                ),
              ),
              child: Container(
                margin: const EdgeInsets.all(1.5),
                decoration: BoxDecoration(
                  color: const Color(0xFF031442),
                  borderRadius: BorderRadius.circular(13.803),
                ),
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 16.0),
                      child: Icon(Icons.email_outlined, color: Colors.white54),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Email',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        height: 1.33,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Send Reset Code Button
          Positioned(
            left: 32,
            top: 711,
            child: Container(
              width: 312,
              height: 55,
              decoration: BoxDecoration(
                color: const Color(0xFF0431AA),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Center(
                child: Text(
                  'Send Reset Code',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
