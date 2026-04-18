import 'package:flutter/material.dart';
import 'package:lawyer_app/Screens/lawyer_screens/lawyer_sign_in_screen.dart';
import 'package:provider/provider.dart';
import '../../provider/auth_provider.dart';

import '../../component/custom_navbar.dart';
import '../Screens/lawyer_screens/ai_analysis_screen.dart';
import '../Screens/lawyer_screens/calender_screen.dart';
import '../Screens/lawyer_screens/case_screen.dart';
import '../Screens/lawyer_screens/document_screen.dart';
import '../Screens/lawyer_screens/home_screen.dart';
import '../Screens/lawyer_screens/profile_screen.dart';

class LawyerNavigator extends StatefulWidget {
  const LawyerNavigator({super.key});

  @override
  State<LawyerNavigator> createState() => _LawyerNavigatorState();
}

class _LawyerNavigatorState extends State<LawyerNavigator> {
  int _selectedIndex = 0;

  static final List<Widget> _screens = [
    const LawyerHomeScreen(),
    const CasesScreen(),
    const TotalCasesScreen(),
    const CalendarScreen(),
    const ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  void initState() {
    super.initState();
    // Initialize auth if needed
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider = Provider.of<LawyerAuthProvider>(context, listen: false);
      authProvider.initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<LawyerAuthProvider>(context);

    // Show loading while checking auth
    if (authProvider.isLoading) {
      return Scaffold(
        backgroundColor: const Color(0xFF17375E),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(color: Colors.white),
              const SizedBox(height: 20),
              Text(
                'Loading...',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Check if user is logged in
    if (!authProvider.isLoggedIn) {
      // If not logged in, redirect to sign in after a delay
      WidgetsBinding.instance.addPostFrameCallback((_) {

        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> LawyerSignIn()));
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedIndex,
        onItemSelected: _onItemTapped,
      ),
      // floatingActionButton:  _selectedIndex == 2
      //     ? FloatingActionButton(
      //   onPressed: () {
      //    if (_selectedIndex == 2) {
      //       // Navigate to upload document
      //       _showUploadOptions(context);
      //     }
      //   },
      //   backgroundColor: const Color(0xFF17375E),
      //   child: const Icon(Icons.add, color: Colors.white),
      // )
      //     : null,
    );
  }

  void _showUploadOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Upload Document',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF17375E),
                ),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.upload_file, color: Color(0xFF17375E)),
                title: const Text('Upload from Device'),
                onTap: () {
                  Navigator.pop(context);
                  // Implement file picker
                },
              ),
              ListTile(
                leading: const Icon(Icons.cloud_upload, color: Color(0xFF17375E)),
                title: const Text('Upload to Cloud'),
                onTap: () {
                  Navigator.pop(context);
                  // Implement cloud upload
                },
              ),
              ListTile(
                leading: const Icon(Icons.scanner, color: Color(0xFF17375E)),
                title: const Text('Scan Document'),
                onTap: () {
                  Navigator.pop(context);
                  // Implement document scanner
                },
              ),
            ],
          ),
        );
      },
    );
  }
}