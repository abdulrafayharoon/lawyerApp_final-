import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../model/document_model.dart';
import '../../component/document_item.dart';

class MyDocumentsScreen extends StatefulWidget {
  const MyDocumentsScreen({super.key});

  @override
  State<MyDocumentsScreen> createState() => _MyDocumentsScreenState();
}

class _MyDocumentsScreenState extends State<MyDocumentsScreen> {
  List<Document> _documents = [];
  List<Document> _filteredDocuments = [];
  String _selectedFilter = 'All';
  bool _isLoading = false;

  final List<String> _filterOptions = [
    'All',
    'Recent',
    'Case Files',
    'Contracts',
    'Evidence',
  ];

  @override
  void initState() {
    super.initState();
    _loadDocuments();
  }

  void _loadDocuments() {
    setState(() {
      _isLoading = true;
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _documents = [
          Document(
            id: 'DOC001',
            name: 'Contract Agreement - ABC Corp.pdf',
            client: 'John Smith',
            uploaded: '2 days ago',
            size: '2.4 MB',
            fileType: 'pdf',
            caseId: 'CL-2024-001',
          ),
          Document(
            id: 'DOC002',
            name: 'Evidence Photos.zip',
            client: 'John Smith',
            uploaded: '1 week ago',
            size: '15.7 MB',
            fileType: 'zip',
            caseId: 'RE-2024-008',
          ),
          Document(
            id: 'DOC003',
            name: 'Court Notice.pdf',
            client: 'John Smith',
            uploaded: '3 days ago',
            size: '1.2 MB',
            fileType: 'pdf',
            caseId: 'CL-2024-001',
          ),
          Document(
            id: 'DOC004',
            name: 'Legal Brief.docx',
            client: 'John Smith',
            uploaded: '2 weeks ago',
            size: '3.1 MB',
            fileType: 'docx',
            caseId: 'FL-2023-045',
          ),
        ];
        _filteredDocuments = _documents;
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title:  Text('My Documents',style: GoogleFonts.nunito(
          color: Colors.white
        ),),
        backgroundColor: const Color(0xFF17375E),
        actions: [
          IconButton(
            icon: const Icon(Icons.upload,color: Colors.white),
            onPressed: _uploadDocument,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _documents.isEmpty
          ? _buildEmptyState()
          : _buildDocumentList(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.folder_open,
            size: 80,
            color: Color(0xFF17375E),
          ),
          const SizedBox(height: 20),
          Text(
            'No Documents',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF17375E),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Your documents will appear here',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: _uploadDocument,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF17375E),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.upload, color: Colors.white),
            label: const Text(
              'Upload Document',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentList() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          color: Colors.grey[50],
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${_filteredDocuments.length} documents',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              GestureDetector(
                onTap: _showFilterOptions,
                child: Row(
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
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _filteredDocuments.length,
            itemBuilder: (context, index) {
              final document = _filteredDocuments[index];
              return Column(
                children: [
                  DocumentItem(
                    document: document,
                    onTap: () => _viewDocument(document),
                    onMoreTap: () => _showDocumentOptions(document),
                  ),
                  if (index < _filteredDocuments.length - 1)
                    const Divider(height: 8),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  void _uploadDocument() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Upload Document'),
        content: const Text('Upload functionality will be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSuccessMessage('Document upload simulated!');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF17375E),
            ),
            child: const Text('Upload'),
          ),
        ],
      ),
    );
  }

  void _viewDocument(Document document) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(document.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Case: ${document.caseId ?? 'N/A'}'),
            Text('Uploaded: ${document.uploaded}'),
            Text('Size: ${document.size}'),
            const SizedBox(height: 20),
            const Text(
              'Document preview would appear here',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSuccessMessage('Download started!');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF17375E),
            ),
            child: const Text('Download'),
          ),
        ],
      ),
    );
  }

  void _showDocumentOptions(Document document) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              document.name,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF17375E),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.remove_red_eye, color: Color(0xFF17375E)),
              title: const Text('View'),
              onTap: () {
                Navigator.pop(context);
                _viewDocument(document);
              },
            ),
            ListTile(
              leading: const Icon(Icons.download, color: Color(0xFF17375E)),
              title: const Text('Download'),
              onTap: () {
                Navigator.pop(context);
                _showSuccessMessage('Downloading ${document.name}...');
              },
            ),
            ListTile(
              leading: const Icon(Icons.share, color: Color(0xFF17375E)),
              title: const Text('Share'),
              onTap: () {
                Navigator.pop(context);
                _showSuccessMessage('Sharing ${document.name}...');
              },
            ),
          ],
        ),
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
                'Filter Documents',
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
    List<Document> filtered = _documents;

    if (_selectedFilter != 'All') {
      filtered = filtered.where((doc) {
        switch (_selectedFilter) {
          case 'Recent':
            return doc.uploaded.contains('day') || doc.uploaded.contains('week');
          case 'Case Files':
            return doc.name.toLowerCase().contains('case') ||
                doc.name.toLowerCase().contains('court');
          case 'Contracts':
            return doc.name.toLowerCase().contains('contract');
          case 'Evidence':
            return doc.name.toLowerCase().contains('evidence') ||
                doc.name.toLowerCase().contains('photo');
          default:
            return true;
        }
      }).toList();
    }

    setState(() {
      _filteredDocuments = filtered;
    });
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
}