import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../component/case_card.dart';
import '../../model/case_model.dart';
import 'case_detail_screen.dart';

class CasesScreen extends StatefulWidget {
  const CasesScreen({super.key});

  @override
  State<CasesScreen> createState() => _CasesScreenState();
}

class _CasesScreenState extends State<CasesScreen> {
  List<Case> _allCases = [];
  List<Case> _filteredCases = [];
  String _selectedFilter = 'All';
  String _searchQuery = '';
  bool _isLoading = false;

  List<String> clientsList = ["John Doe", "Smith", "Bilal", "Ayesha"];
  String? selectedClient;


  // Filter options
  final List<String> _filterOptions = [
    'All',
    'Active',
    'Urgent',
    'Pending',
    'Closed',
    'Civil',
    'Criminal',
    'Family'
  ];

  @override
  void initState() {
    super.initState();
    _loadDummyCases();
  }

  void _loadDummyCases() {
    setState(() {
      _isLoading = true;
    });

    // Simulate loading delay
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _allCases = [
          Case(
            id: 'CASE001',
            clientName: 'John Smith',
            caseType: 'Civil Litigation - Breach of Contract',
            nextHearing: DateTime.now().add(const Duration(days: 7)),
            status: 'Active',
            progress: 0.6,
            caseNumber: 'CL-2024-001',
            description: 'Contract dispute over service agreement',
          ),
          Case(
            id: 'CASE002',
            clientName: 'Sarah Johnson',
            caseType: 'Criminal Defense - Assault',
            nextHearing: DateTime.now().add(const Duration(days: 3)),
            status: 'Urgent',
            progress: 0.8,
            caseNumber: 'CR-2024-015',
            description: 'Self-defense argument with witness statements',
          ),
          Case(
            id: 'CASE003',
            clientName: 'Robert Chen',
            caseType: 'Contract Dispute - Real Estate',
            nextHearing: DateTime.now().add(const Duration(days: 14)),
            status: 'Active',
            progress: 0.3,
            caseNumber: 'CE-2024-008',
            description: 'Property sale agreement breach',
          ),
          Case(
            id: 'CASE004',
            clientName: 'Michael Brown',
            caseType: 'Family Law - Divorce',
            nextHearing: DateTime.now().add(const Duration(days: 21)),
            status: 'Pending',
            progress: 0.4,
            caseNumber: 'FL-2024-003',
            description: 'Child custody and asset division',
          ),
          Case(
            id: 'CASE005',
            clientName: 'Emma Wilson',
            caseType: 'Personal Injury - Car Accident',
            nextHearing: DateTime.now().add(const Duration(days: 5)),
            status: 'Active',
            progress: 0.7,
            caseNumber: 'PI-2024-012',
            description: 'Insurance claim dispute with medical evidence',
          ),
          Case(
            id: 'CASE006',
            clientName: 'David Miller',
            caseType: 'Corporate Law - Merger',
            nextHearing: DateTime.now().add(const Duration(days: 30)),
            status: 'Active',
            progress: 0.2,
            caseNumber: 'CO-2024-005',
            description: 'Company merger legal documentation',
          ),
          Case(
            id: 'CASE007',
            clientName: 'Lisa Anderson',
            caseType: 'Employment Law - Wrongful Termination',
            nextHearing: DateTime.now().add(const Duration(days: 10)),
            status: 'Urgent',
            progress: 0.9,
            caseNumber: 'EL-2024-009',
            description: 'Unlawful dismissal with discrimination claims',
          ),
          Case(
            id: 'CASE008',
            clientName: 'James Wilson',
            caseType: 'Real Estate - Property Dispute',
            nextHearing: DateTime.now().add(const Duration(days: 28)),
            status: 'Closed',
            progress: 1.0,
            caseNumber: 'RE-2023-045',
            description: 'Boundary dispute settled out of court',
          ),
        ];
        _filteredCases = _allCases;
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title:  Text('Cases',style: GoogleFonts.nunito(
          color: Colors.white
        ),),
        backgroundColor: const Color(0xFF17375E),
        actions: [
          IconButton(
            icon: const Icon(Icons.search,color: Colors.white,),
            onPressed: _showSearchDialog,
          ),
          IconButton(
            icon: const Icon(Icons.filter_list,color: Colors.white,),
            onPressed: _showFilterOptions,
          ),
          IconButton(
            icon: const Icon(Icons.add,color: Colors.white,),
            onPressed: _addNewCase,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _allCases.isEmpty
          ? _buildEmptyState()
          : _buildCaseList(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.gavel,
            size: 80,
            color: Color(0xFF17375E),
          ),
          const SizedBox(height: 20),
          Text(
            'No Cases Yet',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF17375E),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Start by adding your first case',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: _addNewCase,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF17375E),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.add, color: Colors.white),
            label: const Text(
              'Add New Case',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCaseList() {
    return Column(
      children: [
        // Stats bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          color: Colors.grey[50],
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${_filteredCases.length} cases',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.filter_alt, size: 16, color: Color(0xFF17375E)),
                  const SizedBox(width: 4),
                  Text(
                    _selectedFilter,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: const Color(0xFF17375E),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Cases list
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _filteredCases.length,
            itemBuilder: (context, index) {
              final caseItem = _filteredCases[index];
              return Column(
                children: [
                  CaseCard(
                    caseItem: caseItem,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CaseDetailScreen(caseItem: caseItem),
                        ),
                      );
                    },

                  ),
                  if (index < _filteredCases.length - 1) const SizedBox(height: 8),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  void _viewCaseDetails(Case caseItem) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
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
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          caseItem.clientName,
                          style: GoogleFonts.poppins(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF17375E),
                          ),
                        ),
                        Text(
                          caseItem.caseType,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getStatusColor(caseItem.status).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      caseItem.status,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: _getStatusColor(caseItem.status),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildCaseDetailRow('Case Number', caseItem.caseNumber ?? 'N/A'),
              _buildCaseDetailRow('Next Hearing', _formatDate(caseItem.nextHearing)),
              _buildCaseDetailRow('Progress', '${(caseItem.progress * 100).toInt()}%'),
              if (caseItem.description != null)
                _buildCaseDetailRow('Description', caseItem.description!),
              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        _editCase(caseItem);
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: const BorderSide(color: Color(0xFF17375E)),
                      ),
                      icon: const Icon(Icons.edit, size: 18),
                      label: const Text('Edit'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        _viewCaseDocuments(caseItem);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF17375E),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      icon: const Icon(Icons.folder, size: 18),
                      label: const Text('Documents'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    _analyzeCaseWithAI(caseItem);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  icon: const Icon(Icons.auto_awesome, size: 18),
                  label: const Text('Analyze with AI'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCaseDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: const Color(0xFF17375E),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) {
        final TextEditingController controller = TextEditingController(text: _searchQuery);
        return AlertDialog(
          title: const Text('Search Cases'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: 'Search by client name, case type, or number...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
                _applyFilters();
              });
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  _searchQuery = '';
                  controller.clear();
                  _applyFilters();
                });
                Navigator.pop(context);
              },
              child:  Text('Clear',style: GoogleFonts.nunito(),),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17375E),
              ),
              child:  Text('Done',style: GoogleFonts.nunito(color: Colors.white),),
            ),
          ],
        );
      },
    );
  }

  void _showFilterOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Filter Cases',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF17375E),
                  ),
                ),
                const SizedBox(height: 20),
                ..._filterOptions.map((filter) => ListTile(
                  leading: Radio<String>(
                    value: filter,
                    groupValue: _selectedFilter,
                    onChanged: (value) {
                      setState(() {
                        _selectedFilter = value!;
                        _applyFilters();
                      });
                      Navigator.pop(context);
                    },
                    activeColor: const Color(0xFF17375E),
                  ),
                  title: Text(filter),
                  onTap: () {
                    setState(() {
                      _selectedFilter = filter;
                      _applyFilters();
                    });
                    Navigator.pop(context);
                  },
                )),
              ],
            ),
          ),
        );
      },
    );
  }

  void _applyFilters() {
    List<Case> filtered = _allCases;

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((caseItem) =>
      caseItem.clientName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          caseItem.caseType.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          (caseItem.caseNumber?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          (caseItem.description?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false)).toList();
    }

    // Apply type filter
    if (_selectedFilter != 'All') {
      filtered = filtered.where((caseItem) {
        switch (_selectedFilter) {
          case 'Active':
            return caseItem.status.toLowerCase() == 'active';
          case 'Urgent':
            return caseItem.status.toLowerCase() == 'urgent';
          case 'Pending':
            return caseItem.status.toLowerCase() == 'pending';
          case 'Closed':
            return caseItem.status.toLowerCase() == 'closed';
          case 'Civil':
            return caseItem.caseType.toLowerCase().contains('civil');
          case 'Criminal':
            return caseItem.caseType.toLowerCase().contains('criminal');
          case 'Family':
            return caseItem.caseType.toLowerCase().contains('family');
          default:
            return true;
        }
      }).toList();
    }

    setState(() {
      _filteredCases = filtered;
    });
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
                final newCase = Case(
                  id: 'CASE00${_allCases.length + 1}',
                  clientName: clientController.text,
                  caseType: typeController.text,
                  nextHearing: DateTime.now().add(const Duration(days: 30)),
                  status: 'Active',
                  progress: 0.1,
                  caseNumber: 'NEW-${DateTime.now().year}-${_allCases.length + 1}',
                  description: descriptionController.text.isNotEmpty ? descriptionController.text : null,
                );

                setState(() {
                  _allCases.insert(0, newCase);
                  _applyFilters();
                });

                Navigator.pop(context);
                _showSuccessMessage('New case added successfully!');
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

  void _editCase(Case caseItem) {
    showDialog(
      context: context,
      builder: (context) {
        final TextEditingController clientController = TextEditingController(text: caseItem.clientName);
        final TextEditingController typeController = TextEditingController(text: caseItem.caseType);
        final TextEditingController descriptionController = TextEditingController(text: caseItem.description ?? '');

        return AlertDialog(
          title: const Text('Edit Case'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: clientController,
                  decoration: const InputDecoration(
                    labelText: 'Client Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: typeController,
                  decoration: const InputDecoration(
                    labelText: 'Case Type',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: caseItem.status,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    border: OutlineInputBorder(),
                  ),
                  items: ['Active', 'Urgent', 'Pending', 'Closed']
                      .map((status) => DropdownMenuItem(
                    value: status,
                    child: Text(status),
                  ))
                      .toList(),
                  onChanged: (value) {
                    // Status would be updated in real implementation
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // In real app, update the case object
                _showSuccessMessage('Case updated successfully!');
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17375E),
              ),
              child: const Text('Save Changes'),
            ),
          ],
        );
      },
    );
  }

  void _viewCaseDocuments(Case caseItem) {
    _showSuccessMessage('Opening documents for ${caseItem.clientName}...');
    // Navigate to documents screen filtered by this case
  }

  void _analyzeCaseWithAI(Case caseItem) {
    _showSuccessMessage('Analyzing ${caseItem.caseType} with AI...');
    // Navigate to AI analysis screen with this case
  }

  void _showSuccessMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'urgent':
        return Colors.red;
      case 'active':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'closed':
        return Colors.blue;
      default:
        return const Color(0xFF17375E);
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}