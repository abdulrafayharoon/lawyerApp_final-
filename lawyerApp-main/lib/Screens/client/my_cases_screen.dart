import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../model/case_model.dart';
import '../../component/case_card.dart';

class MyCasesScreen extends StatefulWidget {
  const MyCasesScreen({super.key});

  @override
  State<MyCasesScreen> createState() => _MyCasesScreenState();
}

class _MyCasesScreenState extends State<MyCasesScreen> {
  List<Case> _cases = [];
  List<Case> _filteredCases = [];
  String _selectedFilter = 'All';
  bool _isLoading = false;

  final List<String> _filterOptions = [
    'All',
    'Active',
    'Pending',
    'Closed',
    'Upcoming',
  ];

  @override
  void initState() {
    super.initState();
    _loadCases();
  }

  void _loadCases() {
    setState(() {
      _isLoading = true;
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _cases = [
          Case(
            id: 'CASE001',
            clientName: 'John Smith',
            caseType: 'Civil Litigation - Breach of Contract',
            nextHearing: DateTime.now().add(const Duration(days: 7)),
            status: 'Active',
            progress: 0.6,
            caseNumber: 'CL-2024-001',
            description: 'Contract dispute with ABC Corporation',
          ),
          Case(
            id: 'CASE002',
            clientName: 'John Smith',
            caseType: 'Property Dispute - Real Estate',
            nextHearing: DateTime.now().add(const Duration(days: 14)),
            status: 'Active',
            progress: 0.3,
            caseNumber: 'RE-2024-008',
            description: 'Boundary dispute with neighbor',
          ),
          Case(
            id: 'CASE003',
            clientName: 'John Smith',
            caseType: 'Family Law - Divorce',
            nextHearing: DateTime.now().add(const Duration(days: 30)),
            status: 'Pending',
            progress: 0.2,
            caseNumber: 'FL-2023-045',
            description: 'Divorce proceedings',
          ),
          Case(
            id: 'CASE004',
            clientName: 'John Smith',
            caseType: 'Criminal Defense - Traffic Violation',
            nextHearing: DateTime.now().subtract(const Duration(days: 30)),
            status: 'Closed',
            progress: 1.0,
            caseNumber: 'CR-2023-112',
            description: 'Speeding ticket case - Resolved',
          ),
        ];
        _filteredCases = _cases;
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false,
        title: Text('My Cases',style: GoogleFonts.nunito(color: Colors.white),),
        backgroundColor: const Color(0xFF17375E),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list,color: Colors.white),
            onPressed: _showFilterOptions,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _cases.isEmpty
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
            'No Cases Found',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF17375E),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Contact your lawyer to start a new case',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: () {
              // Contact lawyer
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF17375E),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.message, color: Colors.white),
            label: const Text(
              'Contact Lawyer',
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
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _filteredCases.length,
            itemBuilder: (context, index) {
              final caseItem = _filteredCases[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: CaseCard(
                  caseItem: caseItem,
                  onTap: () => _viewCaseDetails(caseItem),
                ),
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
              Text(
                'Case Details',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF17375E),
                ),
              ),
              const SizedBox(height: 16),
              _buildDetailRow('Case Number', caseItem.caseNumber ?? 'N/A'),
              _buildDetailRow('Case Type', caseItem.caseType),
              _buildDetailRow('Status', caseItem.status),
              _buildDetailRow('Next Hearing', _formatDate(caseItem.nextHearing)),
              _buildDetailRow('Progress', '${(caseItem.progress * 100).toInt()}%'),
              if (caseItem.description != null)
                _buildDetailRow('Description', caseItem.description!),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // View documents
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: const BorderSide(color: Color(0xFF17375E)),
                      ),
                      icon: const Icon(Icons.folder, size: 18),
                      label: const Text('Documents'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Message lawyer
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF17375E),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      icon: const Icon(Icons.message, size: 18),
                      label: const Text('Message Lawyer'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    // View hearing details
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  icon: const Icon(Icons.calendar_today, size: 18),
                  label: const Text('View Hearing Details'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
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

  void _showFilterOptions() {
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
        );
      },
    );
  }

  void _applyFilters() {
    List<Case> filtered = _cases;

    if (_selectedFilter != 'All') {
      filtered = filtered.where((caseItem) {
        switch (_selectedFilter) {
          case 'Active':
            return caseItem.status.toLowerCase() == 'active';
          case 'Pending':
            return caseItem.status.toLowerCase() == 'pending';
          case 'Closed':
            return caseItem.status.toLowerCase() == 'closed';
          case 'Upcoming':
            return caseItem.nextHearing.isAfter(DateTime.now());
          default:
            return true;
        }
      }).toList();
    }

    setState(() {
      _filteredCases = filtered;
    });
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}