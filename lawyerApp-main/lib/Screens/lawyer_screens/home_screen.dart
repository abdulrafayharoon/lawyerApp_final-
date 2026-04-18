import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lawyer_app/Screens/lawyer_screens/ai_analysis_screen.dart';

import '../../component/ai_suggestion_card.dart';
import '../../component/case_card.dart';
import '../../component/document_item.dart';
import '../../model/case_model.dart';
import '../../model/document_model.dart';
import '../../model/ai_suggestion_model.dart';

class LawyerHomeScreen extends StatefulWidget {
  const LawyerHomeScreen({super.key});

  @override
  State<LawyerHomeScreen> createState() => _LawyerHomeScreenState();
}

class _LawyerHomeScreenState extends State<LawyerHomeScreen> {
  List<String> clientsList = ["Abdul Rafay", "Nafay", "Syed Rafay", "Ahmed"];
  String? selectedClient;
  // Mock data - replace with actual API data
  final List<Case> _activeCases = [
    Case(
      id: 'CASE001',
      clientName: 'Ahmed',
      caseType: 'Civil Litigation',
      nextHearing: DateTime.now().add(const Duration(days: 7)),
      status: 'Active',
      progress: 0.6,
    ),
    Case(
      id: 'CASE002',
      clientName: 'Abdul Nafay',
      caseType: 'Criminal Defense',
      nextHearing: DateTime.now().add(const Duration(days: 3)),
      status: 'Urgent',
      progress: 0.8,
    ),
    Case(
      id: 'CASE003',
      clientName: 'Syed Rafay',
      caseType: 'Contract Dispute',
      nextHearing: DateTime.now().add(const Duration(days: 14)),
      status: 'Active',
      progress: 0.3,
    ),
  ];

  final List<Document> _recentDocuments = [
    Document(
      id: 'DOC001',
      name: 'Contract Agreement.pdf',
      client: 'Ahmed',
      uploaded: '2 hours ago',
      size: '2.4 MB',
    ),
    Document(
      id: 'DOC002',
      name: 'Evidence Photos.zip',
      client: 'Abdul Nafay',
      uploaded: 'Yesterday',
      size: '15.7 MB',
    ),
    Document(
      id: 'DOC003',
      name: 'Legal Brief.docx',
      client: 'Syed Rafay',
      uploaded: '3 days ago',
      size: '1.2 MB',
    ),
  ];

  final List<AISuggestion> _aiSuggestions = [
    AISuggestion(
      id: 'AI001',
      caseId: 'CASE001',
      title: 'Similar Precedent Found',
      description: 'Ahmed v. Abdul Nafay (2022) - Similar breach of contract case with favorable ruling',
      type: 'Case Law',
      confidence: '85%',
      source: 'Supreme Court Database',
    ),
    AISuggestion(
      id: 'AI002',
      caseId: 'CASE002',
      title: 'Legal Strategy Suggestion',
      description: 'Consider self-defense angle based on evidence timeline and witness statements',
      type: 'Strategy',
      confidence: '78%',
      source: 'AI Analysis',
    ),
    AISuggestion(
      id: 'AI003',
      caseId: 'CASE003',
      title: 'Relevant Legal Article',
      description: 'Recent changes in Contract Act 2023 affecting force majeure clauses',
      type: 'Article',
      confidence: '92%',
      source: 'Legal Journal Vol. 45',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildQuickStats(),
              const SizedBox(height: 24),
              Expanded(child: SingleChildScrollView(child: Column(children: [
                _buildActiveCasesSection(),
                const SizedBox(height: 24),
                _buildRecentDocumentsSection(),
                const SizedBox(height: 24),
                _buildAISuggestionsSection(),
                const SizedBox(height: 24),
              ],))),

            ],
          ),
        ),
      ),
      // Add floating action button for quick actions
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showQuickActions(context);
        },
        backgroundColor: const Color(0xFF17375E),
        icon: const Icon(Icons.add, color: Colors.white),
        label:  Text(
          'Quick Action',
          style: GoogleFonts.nunito(color: Colors.white),
        ),
      ),
    );
  }
  void _showScheduleForm(BuildContext context) {
    final nameController = TextEditingController();
    final roomController = TextEditingController();
    final judgeController = TextEditingController();
    DateTime selectedDate = DateTime.now();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 20, right: 20, top: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Schedule New Hearing", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            TextField(controller: nameController, decoration: InputDecoration(labelText: "Client Name")),
            TextField(controller: judgeController, decoration: InputDecoration(labelText: "Judge Name")),
            TextField(controller: roomController, decoration: InputDecoration(labelText: "Court Room #")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // This is where the magic happens!
                print("Case Scheduled for: ${nameController.text}");
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Hearing Scheduled for ${nameController.text}!")),
                );
              },
              child: Text("Save Hearing"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _addNewCase() {
    showDialog(
      context: context,
      builder: (context) {
        final TextEditingController clientController = TextEditingController();
        final TextEditingController typeController = TextEditingController();
        final TextEditingController descriptionController = TextEditingController();

        return AlertDialog(
          title:  Text('Add New Case',style: GoogleFonts.nunito(),),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: clientController,
                  decoration:  InputDecoration(
                    labelText: 'Client Name',
                    labelStyle: GoogleFonts.nunito(),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: typeController,
                  decoration:  InputDecoration(
                    labelText: 'Case Type',
                    labelStyle:GoogleFonts.nunito(),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: selectedClient,
                  decoration: InputDecoration(
                    labelText: "Select Client",
                    labelStyle: GoogleFonts.nunito(),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  items: clientsList.map((client) {
                    return DropdownMenuItem(
                      value: client,
                      child: Text(client),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedClient = value!;
                    });
                  },
                  validator: (value) {
                    if (value == null) return "Please select a client";
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descriptionController,
                  decoration:  InputDecoration(
                    labelStyle: GoogleFonts.nunito(),
                    labelText: 'Description (Optional)',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child:  Text('Cancel',style: GoogleFonts.nunito(),),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17375E),
              ),
              child:  Text('Add Case',style: GoogleFonts.nunito(
                  color: Colors.white
              ),),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Good Morning,',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const Text(
              'Adv. Abdul Rafay ',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17375E),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${_activeCases.length} active cases • 3 hearings this week',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        const CircleAvatar(
          radius: 25,
          backgroundImage: AssetImage('assets/images/profile.png'),
        ),
      ],
    );
  }

  Widget _buildQuickStats() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(Icons.folder, '${_activeCases.length}', 'Active Cases'),
          _buildStatItem(Icons.access_time, '3', 'Due Today'),
          _buildStatItem(Icons.upload_file, '${_recentDocuments.length}', 'Documents'),
          _buildStatItem(Icons.insights, '${_aiSuggestions.length}', 'AI Insights'),
        ],
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF17375E).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: const Color(0xFF17375E)),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF17375E),
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildActiveCasesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Active Cases',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17375E),
              ),
            ),
            TextButton(
              onPressed: () {
                // Navigate to all cases screen
              },
              child: const Text(
                'View All',
                style: TextStyle(
                  color: Color(0xFF17375E),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Column(
          children: _activeCases
              .map((caseItem) => CaseCard(
            caseItem: caseItem,
            onTap: () {
              // Navigate to case details
            },
          ))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildRecentDocumentsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recent Documents',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17375E),
              ),
            ),
            IconButton(
              onPressed: () {
                // Navigate to document management screen
              },
              icon: const Icon(Icons.search, color: Color(0xFF17375E)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: _recentDocuments
                .map((document) => DocumentItem(
              document: document,
              onTap: () {
                // Open document
              },
              onMoreTap: () {
                _showDocumentOptions(context, document);
              },
            ))
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildAISuggestionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'AI Suggestions',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17375E),
              ),
            ),
            IconButton(
              onPressed: () {
                // Navigate to AI analysis screen
              },
              icon: const Icon(Icons.auto_awesome, color: Color(0xFF17375E)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Column(
          children: _aiSuggestions
              .map((suggestion) => AISuggestionCard(
            suggestion: suggestion,
            onTap: () {
              // View suggestion details
            },
          ))
              .toList(),
        ),
        const SizedBox(height: 16),
        // Add AI Analysis CTA
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF17375E),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.auto_awesome, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Analyze Documents with AI',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
               Text(
                'Upload legal documents to get case law precedents, legal strategies, and article recommendations.',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF17375E),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Analyze with AI'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showDocumentOptions(BuildContext context, Document document) {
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
              Text(
                document.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF17375E),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.remove_red_eye, color: Color(0xFF17375E)),
                title: const Text('View Document'),
                onTap: () {
                  Navigator.pop(context);
                  // Open document viewer
                },
              ),
              ListTile(
                leading: const Icon(Icons.download, color: Color(0xFF17375E)),
                title: const Text('Download'),
                onTap: () {
                  Navigator.pop(context);
                  // Download document
                },
              ),
              ListTile(
                leading: const Icon(Icons.share, color: Color(0xFF17375E)),
                title: const Text('Share'),
                onTap: () {
                  Navigator.pop(context);
                  // Share document
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text('Delete', style: TextStyle(color: Colors.red)),
                onTap: () {
                  Navigator.pop(context);
                  // Delete document
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showQuickActions(BuildContext context) {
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Quick Actions',
                style: GoogleFonts.nunito(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF17375E),
                ),
              ),
              const SizedBox(height: 20),
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildQuickActionItem(Icons.add_circle, 'New Case', () {
                    Navigator.pop(context);
                    _addNewCase();
                  }),
                  // FIXED THIS: Just call the function name
                  _buildQuickActionItem(Icons.upload_file, 'Upload Document', () {
                    Navigator.pop(context); // Close the menu first
                    _uploadDocument();
                  }),
                  // FIXED THIS: Just call the function name
                  _buildQuickActionItem(Icons.calendar_today, 'Schedule Hearing', () {
                    Navigator.pop(context); // Close the menu first
                    _showScheduleForm(context);
                  }),
                  _buildQuickActionItem(Icons.auto_awesome, 'AI Analysis', () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> const AiAnalysisScreen()));
                  }),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildQuickActionItem(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: const Color(0xFF17375E)),
            const SizedBox(height: 8),
            Text(
              label,
              style: GoogleFonts.nunito(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> _uploadDocument() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['pdf', 'doc', 'docx', 'txt'],
  );

  if (result != null) {
    String fileName = result.files.single.name;
    print("You picked: $fileName");
    // Now you can send this text to your AIService!
  } else {
    // User canceled the picker
    print("No file selected");
  }
}