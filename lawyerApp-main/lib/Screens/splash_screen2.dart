// import 'package:flutter/material.dart';
// import 'package:lawyer_app/Screens/profile_screen.dart';
//
// class SecondSplashScreen extends StatefulWidget {
//   const SecondSplashScreen({super.key});
//
//   @override
//   State<SecondSplashScreen> createState() => _SecondSplashScreenState();
// }
//
// class _SecondSplashScreenState extends State<SecondSplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//     Future.delayed(const Duration(seconds: 3), () {
//       Navigator.of(context).pushReplacement(
//         MaterialPageRoute(
//           builder: (context) => const SelectRoleScreen(),
//         ),
//       );
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF17375E),
//       body: Stack(
//         children: [
//           Positioned(
//             left: 29.0,
//             top: 389.0,
//             child: const Text(
//               'WELCOME!',
//               style: TextStyle(
//                 fontWeight: FontWeight.w700,
//                 fontSize: 60.0,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
