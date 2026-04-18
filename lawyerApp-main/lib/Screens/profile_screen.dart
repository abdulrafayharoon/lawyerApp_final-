import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'client_sign_in.dart';
import 'lawyer_screens/lawyer_sign_in_screen.dart';

class SelectRoleScreen extends StatelessWidget {
  const SelectRoleScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFF17375E),
        child: Stack(
          children: [
            /// 🔹 TOP ILLUSTRATION IMAGE
            Positioned(
              left: -31,
              top: 19,
              width: 456,
              height: 456,
              child: Image.asset(
                "assets/images/illustration.png",
                fit: BoxFit.contain,
              ),
            ),

            /// 🔹 MAIN CONTENT - Positioned better
            Positioned.fill(
              top: 400,
              child: Column(
                children: [

                  Text(
                    "Please Select One",
                    style: GoogleFonts.nunito(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        /// 🔹 LAWYER BUTTON
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const LawyerSignIn()),
                                );
                              },
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                height: 130,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFA2F9FF),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/images/lawyer.png",
                                      width: 50,
                                      height: 50,
                                      fit: BoxFit.contain,
                                    ),
                                    const SizedBox(height: 10),
                                     Text(
                                      "LAWYER",
                                      style: GoogleFonts.nunito(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF17375E),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        /// 🔹 CLIENT BUTTON
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const ClientSignIn()),
                                );
                              },
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                height: 130,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFD2EFF1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/images/client.png",
                                      width: 50,
                                      height: 50,
                                      fit: BoxFit.contain,
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      "CLIENT",
                                      style: GoogleFonts.nunito(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF17375E),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),


                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}