// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../../model/case_model.dart';
// import 'ai_analysis_screen.dart';
//
// class CaseDetailScreen extends StatefulWidget {
//   final Case caseItem;
//
//   const CaseDetailScreen({super.key, required this.caseItem});
//
//   @override
//   State<CaseDetailScreen> createState() => _CaseDetailScreenState();
// }
//
// class _CaseDetailScreenState extends State<CaseDetailScreen> {
//   late TextEditingController _clientNameController;
//   late TextEditingController _caseTypeController;
//   late TextEditingController _statusController;
//   late DateTime _nextHearing;
//
//   @override
//   void initState() {
//     super.initState();
//     _clientNameController = TextEditingController(text: widget.caseItem.clientName);
//     _caseTypeController = TextEditingController(text: widget.caseItem.caseType);
//     _statusController = TextEditingController(text: widget.caseItem.status);
//     _nextHearing = widget.caseItem.nextHearing;
//   }
//
//   Future<void> _selectDate() async {
//     DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: _nextHearing,
//       firstDate: DateTime(2020),
//       lastDate: DateTime(2050),
//     );
//
//     if (picked != null) {
//       setState(() {
//         _nextHearing = picked;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final caseItem = widget.caseItem;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F7FA),
//       body: Column(
//         children: [
//           // ------------------ HEADER -------------------
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Color(0xFF17375E), Color(0xFF0F2742)],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
//             ),
//             child: SafeArea(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Back Button
//                   GestureDetector(
//                     onTap: () => Navigator.pop(context),
//                     child: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
//                   ),
//                   const SizedBox(height: 20),
//
//                   Text(
//                     caseItem.clientName,
//                     style: GoogleFonts.poppins(
//                       fontSize: 26,
//                       color: Colors.white,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   Text(
//                     caseItem.caseType,
//                     style: GoogleFonts.poppins(
//                       fontSize: 16,
//                       color: Colors.white70,
//                     ),
//                   ),
//
//                   const SizedBox(height: 12),
//
//                   // Status Badge
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.2),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Text(
//                       caseItem.status,
//                       style: GoogleFonts.poppins(
//                         fontSize: 14,
//                         color: Colors.white,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           // ---------------- CONTENT ------------------
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(22),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // EDIT CARD
//                   _buildSectionHeader("Edit Case Details"),
//
//                   const SizedBox(height: 10),
//                   _buildInputField("Client Name", _clientNameController),
//                   const SizedBox(height: 15),
//                   _buildInputField("Case Type", _caseTypeController),
//                   const SizedBox(height: 15),
//                   _buildInputField("Status", _statusController),
//
//                   const SizedBox(height: 20),
//
//                   // DATE SELECTOR
//                   Text("Next Hearing Date",
//                       style: GoogleFonts.poppins(
//                           fontSize: 14, fontWeight: FontWeight.w600)),
//                   const SizedBox(height: 8),
//
//                   GestureDetector(
//                     onTap: _selectDate,
//                     child: Container(
//                       padding:
//                       const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(16),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black12,
//                             blurRadius: 8,
//                             offset: Offset(0, 2),
//                           )
//                         ],
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             "${_nextHearing.day}/${_nextHearing.month}/${_nextHearing.year}",
//                             style: GoogleFonts.poppins(fontSize: 16),
//                           ),
//                           const Icon(Icons.calendar_today, color: Color(0xFF17375E)),
//                         ],
//                       ),
//                     ),
//                   ),
//
//                   const SizedBox(height: 40),
//
//                   // SAVE BUTTON
//                   SizedBox(
//                     width: MediaQuery.of(context).size.width/2,
//                     child: ElevatedButton(
//                       onPressed: () {
//                         Navigator.pop(context, {
//                           "clientName": _clientNameController.text,
//                           "caseType": _caseTypeController.text,
//                           "status": _statusController.text,
//                           "nextHearing": _nextHearing,
//                         });
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF17375E),
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(14),
//                         ),
//                       ),
//                       child: Text("Save Changes",
//                           style: GoogleFonts.poppins(
//                               fontSize: 17, color: Colors.white)),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       // floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
//       floatingActionButton: FloatingActionButton(
//         onPressed: (){
//         Navigator.push(
//         context,
//         MaterialPageRoute(builder: (context) => const AiAnalysisScreen()),
//       );},
//         backgroundColor: Color(0xFF17375E),
//       child: Icon(Icons.add,color: Colors.white),
//       ),
//     );
//   }
//
//   Widget _buildSectionHeader(String title) {
//     return Text(
//       title,
//       style: GoogleFonts.poppins(
//         fontSize: 18,
//         fontWeight: FontWeight.w700,
//         color: const Color(0xFF17375E),
//       ),
//     );
//   }
//
//   Widget _buildInputField(String label, TextEditingController controller) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label,
//             style: GoogleFonts.poppins(
//                 fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey[700])),
//         const SizedBox(height: 6),
//         Container(
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black12,
//                 blurRadius: 8,
//                 offset: Offset(0, 2),
//               )
//             ],
//           ),
//           child: TextField(
//             controller: controller,
//             decoration: InputDecoration(
//               hintText: "Enter $label",
//               border: InputBorder.none,
//               contentPadding:
//               const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }


import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:file_picker/file_picker.dart';
import '../../model/case_model.dart';
import 'ai_analysis_screen.dart';

class CaseDetailScreen extends StatefulWidget {
  final Case caseItem;

  const CaseDetailScreen({super.key, required this.caseItem});

  @override
  State<CaseDetailScreen> createState() => _CaseDetailScreenState();
}

class _CaseDetailScreenState extends State<CaseDetailScreen> {
  late TextEditingController _clientNameController;
  late TextEditingController _caseTypeController;
  late TextEditingController _statusController;
  late DateTime _nextHearing;

  // Changed from List<String> to List<PlatformFile> to handle real files
  List<PlatformFile> _attachedDocuments = [];

  @override
  void initState() {
    super.initState();
    _clientNameController = TextEditingController(text: widget.caseItem.clientName);
    _caseTypeController = TextEditingController(text: widget.caseItem.caseType);
    _statusController = TextEditingController(text: widget.caseItem.status);
    _nextHearing = widget.caseItem.nextHearing;
  }

  Future<void> _selectDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _nextHearing,
      firstDate: DateTime(2020),
      lastDate: DateTime(2050),
    );

    if (picked != null) {
      setState(() {
        _nextHearing = picked;
      });
    }
  }

  // Updated function to pick real files
  Future<void> _pickDocument() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        // Define allowed extensions here
        allowedExtensions: ['pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png'],
        allowMultiple: true,
      );

      if (result != null) {
        setState(() {
          // Add newly picked files to the existing list
          _attachedDocuments.addAll(result.files);
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("${result.files.length} document(s) added"),
            backgroundColor: const Color(0xFF17375E),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error picking file: $e")),
      );
    }
  }

  void _removeDocument(int index) {
    setState(() {
      _attachedDocuments.removeAt(index);
    });
  }

  // Helper to get icon based on extension
  IconData _getFileIcon(String? extension) {
    switch (extension?.toLowerCase()) {
      case 'pdf':
        return Icons.picture_as_pdf;
      case 'jpg':
      case 'jpeg':
      case 'png':
        return Icons.image;
      case 'doc':
      case 'docx':
        return Icons.article; // Word doc icon
      default:
        return Icons.insert_drive_file;
    }
  }

  // Helper to format file size
  String _formatBytes(int bytes, int decimals) {
    if (bytes <= 0) return "0 B";
    const suffixes = ["B", "KB", "MB", "GB", "TB"];
    var i = (bytes.toString().length - 1) ~/ 3; // approximate log10
    // Adjust logic slightly for simpler calculation without dart:math
    if (i >= suffixes.length) i = suffixes.length - 1;
    double size = bytes / (1024 * i == 0 ? 1 : 1 << (10 * i)); // bitwise shift for power of 1024
    // Simple rounding string fix
    return "${size.toStringAsFixed(decimals)} ${suffixes[i]}";
  }

  @override
  Widget build(BuildContext context) {
    final caseItem = widget.caseItem;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: Column(
        children: [
          // ------------------ HEADER -------------------
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF17375E), Color(0xFF0F2742)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    caseItem.clientName,
                    style: GoogleFonts.poppins(
                      fontSize: 26,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    caseItem.caseType,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      caseItem.status,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ---------------- CONTENT ------------------
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader("Edit Case Details"),
                  const SizedBox(height: 10),
                  _buildInputField("Client Name", _clientNameController),
                  const SizedBox(height: 15),
                  _buildInputField("Case Type", _caseTypeController),
                  const SizedBox(height: 15),
                  _buildInputField("Status", _statusController),

                  const SizedBox(height: 25),

                  // DATE SELECTOR
                  Text("Next Hearing Date",
                      style: GoogleFonts.poppins(
                          fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF17375E))),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: _selectDate,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          )
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "${_nextHearing.day}/${_nextHearing.month}/${_nextHearing.year}",
                            style: GoogleFonts.poppins(fontSize: 16),
                          ),
                          const Icon(Icons.calendar_today, color: Color(0xFF17375E)),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // ---------------- DOCUMENTS SECTION ------------------
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Case Documents",
                          style: GoogleFonts.poppins(
                              fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF17375E))),
                      InkWell(
                        onTap: _pickDocument,
                        child: Text("+ Upload",
                            style: GoogleFonts.poppins(
                                fontSize: 14, fontWeight: FontWeight.w600, color: Colors.blueAccent)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Document List Container
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        if (_attachedDocuments.isEmpty)
                          Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              children: [
                                Icon(Icons.folder_open, size: 40, color: Colors.grey[300]),
                                const SizedBox(height: 8),
                                Text(
                                    "No documents attached yet",
                                    style: GoogleFonts.poppins(color: Colors.grey)
                                ),
                              ],
                            ),
                          )
                        else
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: _attachedDocuments.length,
                            separatorBuilder: (context, index) => const Divider(height: 1),
                            itemBuilder: (context, index) {
                              final file = _attachedDocuments[index];
                              return ListTile(
                                leading: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                      color: const Color(0xFF17375E).withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: Icon(
                                      _getFileIcon(file.extension),
                                      color: const Color(0xFF17375E)
                                  ),
                                ),
                                title: Text(
                                  file.name,
                                  style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                subtitle: Text(
                                  _formatBytes(file.size, 1),
                                  style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey),
                                ),
                                trailing: IconButton(
                                  icon: const Icon(Icons.close, size: 18, color: Colors.redAccent),
                                  onPressed: () => _removeDocument(index),
                                ),
                              );
                            },
                          ),

                        // Quick Add Button inside the card
                        InkWell(
                          onTap: _pickDocument,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: Colors.grey[50],
                              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.attach_file, size: 18, color: Color(0xFF17375E)),
                                const SizedBox(width: 8),
                                Text("Attach File (PDF, Img, Doc)",
                                    style: GoogleFonts.poppins(
                                        color: const Color(0xFF17375E),
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13
                                    )
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // SAVE BUTTON
                  Center(
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          // Pass back the real list of files if needed
                          Navigator.pop(context, {
                            "clientName": _clientNameController.text,
                            "caseType": _caseTypeController.text,
                            "status": _statusController.text,
                            "nextHearing": _nextHearing,
                            "documents": _attachedDocuments, // passing files back
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF17375E),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text("Save Changes",
                            style: GoogleFonts.poppins(
                                fontSize: 17, color: Colors.white)),
                      ),
                    ),
                  ),

                  // Extra space for FAB
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),

      // ---------------- AI ANALYSIS FAB ------------------
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AiAnalysisScreen()),
          );
        },
        backgroundColor: const Color(0xFF17375E),
        icon: const Icon(Icons.auto_awesome, color: Colors.amberAccent),
        label: Text(
          "AI Analysis",
          style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 15
          ),
        ),
        elevation: 4,
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: const Color(0xFF17375E),
      ),
    );
  }

  Widget _buildInputField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: GoogleFonts.poppins(
                fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey[700])),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: Offset(0, 2),
              )
            ],
          ),
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: "Enter $label",
              border: InputBorder.none,
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
          ),
        ),
      ],
    );
  }
}