import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../provider/auth_provider.dart';

class LawyerSignUpScreen extends StatefulWidget {
  @override
  _LawyerSignUpScreenState createState() => _LawyerSignUpScreenState();
}

class _LawyerSignUpScreenState extends State<LawyerSignUpScreen> {
  final _formKey = GlobalKey<FormState>();

  String name = '';
  String email = '';
  String password = '';
  String confirmPassword = '';
  String barCouncilNumber = '';
  String specialization = '';
  String yearsOfPractice = '';
  String phone = '';
  String lawFirm = '';

  // Specialization options
  final List<String> specializationOptions = [
    'Civil Law',
    'Criminal Law',
    'Corporate Law',
    'Family Law',
    'Intellectual Property',
    'Real Estate Law',
    'Tax Law',
    'Labor Law',
    'Constitutional Law',
    'International Law',
    'Environmental Law',
    'Cyber Law',
    'Banking Law',
    'Immigration Law',
    'Medical Law'
  ];

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<LawyerAuthProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF17375E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF17375E),
        elevation: 0,
        title:  Text(
          "Lawyer Sign-Up",
          style: GoogleFonts.nunito(color:Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
               Text(
                "Create your professional account",
                style: GoogleFonts.nunito(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
               Text(
                "Sign up to start managing cases and connecting with clients",
                style: GoogleFonts.nunito(color: Colors.white70, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              // Error message if any
              if (authProvider.errorMessage != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.red),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error, color: Colors.red),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          authProvider.errorMessage!,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, size: 18, color: Colors.white),
                        onPressed: () => authProvider.clearError(),
                      ),
                    ],
                  ),
                ),

              // Name
              _buildTextField(
                label: 'Full Name',
                icon: Icons.person,
                onChanged: (value) => name = value,
                validator: (value) =>
                value!.isEmpty ? 'Please enter your name' : null,
              ),
              const SizedBox(height: 15),

              // Email
              _buildTextField(
                label: 'Email',
                icon: Icons.email,
                onChanged: (value) => email = value,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value!.isEmpty) return 'Please enter your email';
                  if (!value.contains('@')) return 'Enter a valid email';
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Phone Number
              _buildTextField(
                label: 'Phone Number',
                icon: Icons.phone,
                onChanged: (value) => phone = value,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value!.isEmpty) return 'Please enter your phone number';
                  if (value.length < 10) return 'Enter a valid phone number';
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Password
              _buildTextField(
                label: 'Password',
                icon: Icons.lock,
                obscureText: true,
                onChanged: (value) => password = value,
                validator: (value) {
                  if (value!.isEmpty) return 'Please enter your password';
                  if (value.length < 8)
                    return 'Password must be at least 8 characters';
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Confirm Password
              _buildTextField(
                label: 'Confirm Password',
                icon: Icons.lock_outline,
                obscureText: true,
                onChanged: (value) => confirmPassword = value,
                validator: (value) =>
                value != password ? 'Passwords do not match' : null,
              ),
              const SizedBox(height: 15),

              // Bar Council Number
              _buildTextField(
                label: 'Bar Council Number',
                icon: Icons.badge,
                onChanged: (value) => barCouncilNumber = value,
                validator: (value) =>
                value!.isEmpty ? 'Please enter your bar council number' : null,
              ),
              const SizedBox(height: 15),

              // Specialization Dropdown
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF2B4D7E),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButtonFormField<String>(
                  value: specialization.isEmpty ? null : specialization,
                  dropdownColor: const Color(0xFF2B4D7E),
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Specialization',
                    labelStyle: const TextStyle(color: Colors.white70),
                    prefixIcon: const Icon(Icons.work, color: Colors.white70),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: const Color(0xFF2B4D7E),
                  ),
                  items: specializationOptions.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value, style: const TextStyle(color: Colors.white)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      specialization = value!;
                    });
                  },
                  validator: (value) =>
                  value == null ? 'Please select your specialization' : null,
                  hint: const Text(
                    'Select Specialization',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // Years of Practice
              _buildTextField(
                label: 'Years of Practice',
                icon: Icons.timeline,
                keyboardType: TextInputType.number,
                onChanged: (value) => yearsOfPractice = value,
                validator: (value) {
                  if (value!.isEmpty) return 'Please enter years of practice';
                  final years = int.tryParse(value);
                  if (years == null) return 'Please enter a valid number';
                  if (years < 0) return 'Years cannot be negative';
                  if (years > 60) return 'Please enter a realistic value';
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Law Firm (Optional)
              _buildTextField(
                label: 'Law Firm / Organization (Optional)',
                icon: Icons.business,
                onChanged: (value) => lawFirm = value,
              ),
              const SizedBox(height: 30),


              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: authProvider.isLoading
                      ? null
                      : () async {
                    if (_formKey.currentState!.validate()) {
                      final success = await authProvider.lawyerSignUp(
                        name: name,
                        email: email,
                        password: password,
                        phone: phone,
                        barCouncilNumber: barCouncilNumber,
                        specialization: specialization,
                        yearsOfPractice: yearsOfPractice,
                        lawFirm: lawFirm.isNotEmpty ? lawFirm : null,
                      );

                      if (success && context.mounted) {
                        _showSuccessDialog(context);
                      }
                    }
                  },
                  child: authProvider.isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Ink(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF00C6FF), Color(0xFF0072FF)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child:  Center(
                      child: Text(
                        "Complete Registration",
                        style: GoogleFonts.nunito(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Already have account
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Text(
                    "Already have a lawyer account? ",
                    style: GoogleFonts.nunito(color: Colors.white70),
                  ),
                  InkWell(
                    onTap: authProvider.isLoading
                        ? null
                        : () {
                      Navigator.pop(context);
                    },
                    child:  Text(
                      " Login",
                      style: GoogleFonts.nunito(
                          color: Color(0xFF00C6FF),
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    required Function(String) onChanged,
    String? Function(String?)? validator,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      style: const TextStyle(color: Colors.white),
      obscureText: obscureText,
      keyboardType: keyboardType,
      onChanged: onChanged,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: const Color(0xFF2B4D7E),
        prefixIcon: Icon(icon, color: Colors.white70),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF17375E),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Column(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 50,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Registration Complete!',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Your lawyer account has been created successfully.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF2B4D7E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                children: [
                  Text(
                    'You can now sign in and start using the app.',
                    style: TextStyle(
                      color: Color(0xFF00C6FF),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                Navigator.pop(context); // Go back to sign in
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00C6FF),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Back to Login',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}