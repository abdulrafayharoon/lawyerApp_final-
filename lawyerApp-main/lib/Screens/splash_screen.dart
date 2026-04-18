import 'package:flutter/material.dart';
import 'package:lawyer_app/Screens/profile_screen.dart';
import 'package:provider/provider.dart';
import 'package:lawyer_app/provider/auth_provider.dart';
import 'package:lawyer_app/screens/client/client_navigator.dart';
import '../provider/client_provider.dart';
import '../services/navigation_manager.dart';
import 'client/client_navigator.dart' hide ClientNavigator;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeApp();
    });
  }

  Future<void> _initializeApp() async {
    // Get both providers
    final lawyerProvider = Provider.of<LawyerAuthProvider>(context, listen: false);
    final clientProvider = Provider.of<ClientAuthProvider>(context, listen: false);

    // Initialize both auth states
    await Future.wait([
      lawyerProvider.initialize(),
      clientProvider.initialize(),
    ]);

    // Navigate based on login state
    Future.delayed(const Duration(seconds: 2), () {
      if (lawyerProvider.isLoggedIn) {

        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const LawyerNavigator(),
          ),
        );
      } else if (clientProvider.isLoggedIn) {

        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const ClientNavigator(),
          ),
        );
      } else {
        // No one is logged in, go to role selection
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const SelectRoleScreen(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF17375E),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/87c67a7ea3574dbe1ebaef76d5ef1be8209105fa.png',
              width: 400,
              height: 400,
            ),
            const SizedBox(height: 20),
            const CircularProgressIndicator(
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}