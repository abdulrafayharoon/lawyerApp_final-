// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../../component/document_item.dart';
// import '../../model/document_model.dart';
//
// class DocumentsScreen extends StatefulWidget {
//   const DocumentsScreen({super.key});
//
//   @override
//   State<DocumentsScreen> createState() => _DocumentsScreenState();
// }
//
// class _DocumentsScreenState extends State<DocumentsScreen> {
//   final ImagePicker _picker = ImagePicker();
//   List<Document> _documents = [];
//   List<Document> _filteredDocuments = [];
//   String _selectedFilter = 'All';
//   String _searchQuery = '';
//   bool _isLoading = false;
//
//   // Filter options
//   final List<String> _filterOptions = [
//     'All',
//     'Recent',
//     'Case Files',
//     'Contracts',
//     'Evidence',
//     'Briefs',
//     'PDF',
//     'Images'
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _loadDummyDocuments();
//   }
//
//   void _loadDummyDocuments() {
//     setState(() {
//       _isLoading = true;
//     });
//
//     // Simulate loading delay
//     Future.delayed(const Duration(milliseconds: 500), () {
//       setState(() {
//         _documents = [
//           Document(
//             id: 'DOC001',
//             name: 'Contract Agreement - Smith v. Johnson.pdf',
//             client: 'John Smith',
//             uploaded: '2 hours ago',
//             size: '2.4 MB',
//             fileType: 'pdf',
//             caseId: 'CASE001',
//             uploadDate: DateTime.now().subtract(const Duration(hours: 2)),
//           ),
//           Document(
//             id: 'DOC002',
//             name: 'Evidence Photos - Crime Scene.zip',
//             client: 'Sarah Johnson',
//             uploaded: 'Yesterday',
//             size: '15.7 MB',
//             fileType: 'zip',
//             caseId: 'CASE002',
//             uploadDate: DateTime.now().subtract(const Duration(days: 1)),
//           ),
//           Document(
//             id: 'DOC003',
//             name: 'Legal Brief - Contract Dispute.docx',
//             client: 'Robert Chen',
//             uploaded: '3 days ago',
//             size: '1.2 MB',
//             fileType: 'docx',
//             caseId: 'CASE003',
//             uploadDate: DateTime.now().subtract(const Duration(days: 3)),
//           ),
//           Document(
//             id: 'DOC004',
//             name: 'Court Order - Case #45876.pdf',
//             client: 'Michael Brown',
//             uploaded: '1 week ago',
//             size: '3.1 MB',
//             fileType: 'pdf',
//             caseId: 'CASE004',
//             uploadDate: DateTime.now().subtract(const Duration(days: 7)),
//           ),
//           Document(
//             id: 'DOC005',
//             name: 'Witness Statement - Emma Wilson.jpg',
//             client: 'Emma Wilson',
//             uploaded: '2 weeks ago',
//             size: '4.5 MB',
//             fileType: 'jpg',
//             caseId: 'CASE005',
//             uploadDate: DateTime.now().subtract(const Duration(days: 14)),
//           ),
//           Document(
//             id: 'DOC006',
//             name: 'Financial Records - Fraud Case.xlsx',
//             client: 'David Miller',
//             uploaded: '3 weeks ago',
//             size: '8.2 MB',
//             fileType: 'xlsx',
//             caseId: 'CASE006',
//             uploadDate: DateTime.now().subtract(const Duration(days: 21)),
//           ),
//           Document(
//             id: 'DOC007',
//             name: 'Medical Reports - Personal Injury.pdf',
//             client: 'Lisa Anderson',
//             uploaded: '1 month ago',
//             size: '6.3 MB',
//             fileType: 'pdf',
//             caseId: 'CASE007',
//             uploadDate: DateTime.now().subtract(const Duration(days: 30)),
//           ),
//           Document(
//             id: 'DOC008',
//             name: 'Property Deed - Real Estate Case.pdf',
//             client: 'James Wilson',
//             uploaded: '2 months ago',
//             size: '5.8 MB',
//             fileType: 'pdf',
//             caseId: 'CASE008',
//             uploadDate: DateTime.now().subtract(const Duration(days: 60)),
//           ),
//         ];
//         _filteredDocuments = _documents;
//         _isLoading = false;
//       });
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//       automaticallyImplyLeading: false,
//         title:  Text('Documents',style: GoogleFonts.nunito(color: Colors.white),),
//         backgroundColor: const Color(0xFF17375E),
//         actions: [
//           IconButton(
//             icon:  Icon(Icons.search,color: Colors.white,),
//             onPressed: _showSearchDialog,
//           ),
//           IconButton(
//             icon: const Icon(Icons.filter_list,color: Colors.white,),
//             onPressed: _showFilterOptions,
//           ),
//           IconButton(
//             icon: const Icon(Icons.sort,color: Colors.white,),
//             onPressed: _showSortOptions,
//           ),
//         ],
//       ),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : _documents.isEmpty
//           ? _buildEmptyState()
//           : _buildDocumentList(),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: _showUploadOptions,
//         backgroundColor: const Color(0xFF17375E),
//         icon: const Icon(Icons.upload, color: Colors.white),
//         label: const Text(
//           'Upload',
//           style: TextStyle(color: Colors.white),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const Icon(
//             Icons.folder_open,
//             size: 80,
//             color: Color(0xFF17375E),
//           ),
//           const SizedBox(height: 20),
//           Text(
//             'No Documents Yet',
//             style: GoogleFonts.poppins(
//               fontSize: 24,
//               fontWeight: FontWeight.w600,
//               color: const Color(0xFF17375E),
//             ),
//           ),
//           const SizedBox(height: 12),
//           Text(
//             'Upload your first legal document',
//             style: GoogleFonts.poppins(
//               fontSize: 16,
//               color: Colors.grey,
//             ),
//           ),
//           const SizedBox(height: 30),
//           ElevatedButton.icon(
//             onPressed: _showUploadOptions,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFF17375E),
//               padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             icon: const Icon(Icons.upload, color: Colors.white),
//             label: const Text(
//               'Upload Document',
//               style: TextStyle(color: Colors.white, fontSize: 16),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildDocumentList() {
//     return Column(
//       children: [
//         // Stats bar
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           color: Colors.grey[50],
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 '${_filteredDocuments.length} documents',
//                 style: GoogleFonts.poppins(
//                   fontSize: 14,
//                   color: Colors.grey[600],
//                 ),
//               ),
//               Row(
//                 children: [
//                   const Icon(Icons.filter_alt, size: 16, color: Color(0xFF17375E)),
//                   const SizedBox(width: 4),
//                   Text(
//                     _selectedFilter,
//                     style: GoogleFonts.poppins(
//                       fontSize: 14,
//                       color: const Color(0xFF17375E),
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//
//         // Documents list
//         Expanded(
//           child: ListView.builder(
//             padding: const EdgeInsets.all(16),
//             itemCount: _filteredDocuments.length,
//             itemBuilder: (context, index) {
//               final document = _filteredDocuments[index];
//               return Column(
//                 children: [
//                   DocumentItem(
//                     document: document,
//                     onTap: () => _viewDocument(document),
//                     onMoreTap: () => _showDocumentOptions(context, document),
//                   ),
//                   if (index < _filteredDocuments.length - 1)
//                     const Divider(height: 8),
//                 ],
//               );
//             },
//           ),
//         ),
//
//         // Storage usage
//         Container(
//           padding: const EdgeInsets.all(16),
//           color: Colors.grey[50],
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'Storage',
//                     style: GoogleFonts.poppins(
//                       fontSize: 14,
//                       color: Colors.grey[600],
//                     ),
//                   ),
//                   Text(
//                     '2.8 GB / 10 GB',
//                     style: GoogleFonts.poppins(
//                       fontSize: 14,
//                       color: const Color(0xFF17375E),
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 8),
//               LinearProgressIndicator(
//                 value: 0.28,
//                 backgroundColor: Colors.grey[300],
//                 color: const Color(0xFF17375E),
//                 minHeight: 6,
//                 borderRadius: BorderRadius.circular(3),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
//
//   void _showUploadOptions() {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       isScrollControlled: true,
//       builder: (context) {
//         return Container(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const SizedBox(height: 10),
//               Container(
//                 width: 40,
//                 height: 4,
//                 decoration: BoxDecoration(
//                   color: Colors.grey[300],
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               Text(
//                 'Upload Document',
//                 style: GoogleFonts.poppins(
//                   fontSize: 20,
//                   fontWeight: FontWeight.w600,
//                   color: const Color(0xFF17375E),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               GridView.count(
//                 shrinkWrap: true,
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 16,
//                 mainAxisSpacing: 16,
//                 children: [
//                   _buildUploadOption(
//                     icon: Icons.folder_open,
//                     label: 'Browse Files',
//                     onTap: () => _pickDocumentFromFiles(),
//                   ),
//                   _buildUploadOption(
//                     icon: Icons.camera_alt,
//                     label: 'Take Photo',
//                     onTap: () => _takePhoto(),
//                   ),
//                   _buildUploadOption(
//                     icon: Icons.scanner,
//                     label: 'Scan Document',
//                     onTap: () => _scanDocument(),
//                   ),
//                   _buildUploadOption(
//                     icon: Icons.cloud_upload,
//                     label: 'Cloud Import',
//                     onTap: () => _importFromCloud(),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),
//               SizedBox(
//                 width: double.infinity,
//                 child: TextButton(
//                   onPressed: () => Navigator.pop(context),
//                   child: const Text('Cancel'),
//                 ),
//               ),
//               const SizedBox(height: 10),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildUploadOption({
//     required IconData icon,
//     required String label,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: () {
//         Navigator.pop(context);
//         onTap();
//       },
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.withOpacity(0.1),
//               blurRadius: 10,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: const Color(0xFF17375E).withOpacity(0.1),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(icon, size: 28, color: const Color(0xFF17375E)),
//             ),
//             const SizedBox(height: 12),
//             Text(
//               label,
//               style: GoogleFonts.poppins(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w500,
//                 color: const Color(0xFF17375E),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Future<void> _pickDocumentFromFiles() async {
//     // Simulate file picking
//     setState(() {
//       _isLoading = true;
//     });
//
//     await Future.delayed(const Duration(seconds: 1));
//
//     final newDocument = Document(
//       id: 'DOC00${_documents.length + 1}',
//       name: 'New Uploaded Document.pdf',
//       client: 'New Client',
//       uploaded: 'Just now',
//       size: '2.1 MB',
//       fileType: 'pdf',
//       caseId: 'CASE00${_documents.length + 1}',
//       uploadDate: DateTime.now(),
//     );
//
//     setState(() {
//       _documents.insert(0, newDocument);
//       _applyFilters();
//       _isLoading = false;
//     });
//
//     _showSuccessMessage('Document uploaded successfully!');
//   }
//
//   Future<void> _takePhoto() async {
//     final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
//     if (photo != null) {
//       setState(() {
//         _isLoading = true;
//       });
//
//       await Future.delayed(const Duration(seconds: 1));
//
//       final newDocument = Document(
//         id: 'PHOTO00${_documents.length + 1}',
//         name: 'Photo Evidence.jpg',
//         client: 'Photo Client',
//         uploaded: 'Just now',
//         size: '3.5 MB',
//         fileType: 'jpg',
//         caseId: 'PHOTO00${_documents.length + 1}',
//         uploadDate: DateTime.now(),
//       );
//
//       setState(() {
//         _documents.insert(0, newDocument);
//         _applyFilters();
//         _isLoading = false;
//       });
//
//       _showSuccessMessage('Photo uploaded successfully!');
//     }
//   }
//
//   Future<void> _scanDocument() async {
//     // Simulate scanning
//     setState(() {
//       _isLoading = true;
//     });
//
//     await Future.delayed(const Duration(seconds: 2));
//
//     final newDocument = Document(
//       id: 'SCAN00${_documents.length + 1}',
//       name: 'Scanned Document.pdf',
//       client: 'Scan Client',
//       uploaded: 'Just now',
//       size: '1.8 MB',
//       fileType: 'pdf',
//       caseId: 'SCAN00${_documents.length + 1}',
//       uploadDate: DateTime.now(),
//     );
//
//     setState(() {
//       _documents.insert(0, newDocument);
//       _applyFilters();
//       _isLoading = false;
//     });
//
//     _showSuccessMessage('Document scanned and uploaded!');
//   }
//
//   Future<void> _importFromCloud() async {
//     // Simulate cloud import
//     setState(() {
//       _isLoading = true;
//     });
//
//     await Future.delayed(const Duration(seconds: 1));
//
//     final newDocument = Document(
//       id: 'CLOUD00${_documents.length + 1}',
//       name: 'Cloud Imported Document.docx',
//       client: 'Cloud Client',
//       uploaded: 'Just now',
//       size: '4.2 MB',
//       fileType: 'docx',
//       caseId: 'CLOUD00${_documents.length + 1}',
//       uploadDate: DateTime.now(),
//     );
//
//     setState(() {
//       _documents.insert(0, newDocument);
//       _applyFilters();
//       _isLoading = false;
//     });
//
//     _showSuccessMessage('Document imported from cloud!');
//   }
//
//   void _viewDocument(Document document) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Row(
//           children: [
//             const Icon(Icons.description, color: Color(0xFF17375E)),
//             const SizedBox(width: 10),
//             Expanded(
//               child: Text(
//                 document.name,
//                 style: GoogleFonts.poppins(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                   color: const Color(0xFF17375E),
//                 ),
//               ),
//             ),
//           ],
//         ),
//         content: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               _buildDocumentDetail('Client', document.client),
//               _buildDocumentDetail('Uploaded', document.uploaded),
//               _buildDocumentDetail('Size', document.size),
//               if (document.caseId != null)
//                 _buildDocumentDetail('Case ID', document.caseId!),
//               if (document.fileType != null)
//                 _buildDocumentDetail('File Type', document.fileType!.toUpperCase()),
//               const SizedBox(height: 20),
//               const Divider(),
//               const SizedBox(height: 10),
//               Text(
//                 'Document Preview',
//                 style: GoogleFonts.poppins(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Container(
//                 height: 200,
//                 decoration: BoxDecoration(
//                   color: Colors.grey[100],
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: Colors.grey[300]!),
//                 ),
//                 child: const Center(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Icons.picture_as_pdf, size: 60, color: Colors.red),
//                       SizedBox(height: 10),
//                       Text('Document Preview'),
//                       Text('(PDF Viewer would appear here)'),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Close'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               Navigator.pop(context);
//               _downloadDocument(document);
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFF17375E),
//             ),
//             child: const Text('Download'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildDocumentDetail(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: 100,
//             child: Text(
//               '$label:',
//               style: GoogleFonts.poppins(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.grey[700],
//               ),
//             ),
//           ),
//           Expanded(
//             child: Text(
//               value,
//               style: GoogleFonts.poppins(
//                 fontSize: 14,
//                 color: const Color(0xFF17375E),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _showDocumentOptions(BuildContext context, Document document) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) {
//         return Container(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(
//                 document.name,
//                 style: GoogleFonts.poppins(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                   color: const Color(0xFF17375E),
//                 ),
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 20),
//               _buildOptionTile(Icons.remove_red_eye, 'View', () {
//                 Navigator.pop(context);
//                 _viewDocument(document);
//               }),
//               _buildOptionTile(Icons.download, 'Download', () {
//                 Navigator.pop(context);
//                 _downloadDocument(document);
//               }),
//               _buildOptionTile(Icons.share, 'Share', () {
//                 Navigator.pop(context);
//                 _shareDocument(document);
//               }),
//               _buildOptionTile(Icons.auto_awesome, 'AI Analyze', () {
//                 Navigator.pop(context);
//                 _analyzeWithAI(document);
//               }),
//               _buildOptionTile(Icons.edit, 'Rename', () {
//                 Navigator.pop(context);
//                 _renameDocument(document);
//               }),
//               _buildOptionTile(Icons.delete, 'Delete', () {
//                 Navigator.pop(context);
//                 _deleteDocument(document);
//               }, isDelete: true),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildOptionTile(IconData icon, String label, VoidCallback onTap,
//       {bool isDelete = false}) {
//     return ListTile(
//       leading: Icon(
//         icon,
//         color: isDelete ? Colors.red : const Color(0xFF17375E),
//       ),
//       title: Text(
//         label,
//         style: TextStyle(
//           color: isDelete ? Colors.red : const Color(0xFF17375E),
//         ),
//       ),
//       onTap: onTap,
//     );
//   }
//
//   void _downloadDocument(Document document) {
//     _showSuccessMessage('Downloading ${document.name}...');
//   }
//
//   void _shareDocument(Document document) {
//     _showSuccessMessage('Sharing ${document.name}...');
//   }
//
//   void _analyzeWithAI(Document document) {
//     _showSuccessMessage('Sending ${document.name} for AI analysis...');
//     // Navigate to AI analysis screen with this document
//     // Navigator.push(context, MaterialPageRoute(builder: (context) => AiAnalysisScreen(document: document)));
//   }
//
//   void _renameDocument(Document document) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         final TextEditingController controller =
//         TextEditingController(text: document.name);
//         return AlertDialog(
//           title: const Text('Rename Document'),
//           content: TextField(
//             controller: controller,
//             decoration: const InputDecoration(
//               hintText: 'Enter new document name',
//               border: OutlineInputBorder(),
//             ),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('Cancel'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   document.name = controller.text;
//                 });
//                 Navigator.pop(context);
//                 _showSuccessMessage('Document renamed!');
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF17375E),
//               ),
//               child: const Text('Rename'),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   void _deleteDocument(Document document) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Delete Document'),
//         content: Text('Are you sure you want to delete "${document.name}"?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               setState(() {
//                 _documents.remove(document);
//                 _applyFilters();
//               });
//               Navigator.pop(context);
//               _showSuccessMessage('Document deleted!');
//             },
//             style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//             child: const Text('Delete'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _showSearchDialog() {
//     showDialog(
//       context: context,
//       builder: (context) {
//         final TextEditingController controller =
//         TextEditingController(text: _searchQuery);
//         return AlertDialog(
//           title: const Text('Search Documents'),
//           content: TextField(
//             controller: controller,
//             decoration: const InputDecoration(
//               hintText: 'Search by name, client, or type...',
//               prefixIcon: Icon(Icons.search),
//               border: OutlineInputBorder(),
//             ),
//             onChanged: (value) {
//               setState(() {
//                 _searchQuery = value;
//                 _applyFilters();
//               });
//             },
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 setState(() {
//                   _searchQuery = '';
//                   controller.clear();
//                   _applyFilters();
//                 });
//                 Navigator.pop(context);
//               },
//               child: const Text('Clear'),
//             ),
//             ElevatedButton(
//               onPressed: () => Navigator.pop(context),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF17375E),
//               ),
//               child: const Text('Done'),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   void _showFilterOptions() {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) {
//         return SingleChildScrollView(
//           child: Container(
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   'Filter Documents',
//                   style: GoogleFonts.poppins(
//                     fontSize: 20,
//                     fontWeight: FontWeight.w600,
//                     color: const Color(0xFF17375E),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 ..._filterOptions.map((filter) => ListTile(
//                   leading: Radio<String>(
//                     value: filter,
//                     groupValue: _selectedFilter,
//                     onChanged: (value) {
//                       setState(() {
//                         _selectedFilter = value!;
//                         _applyFilters();
//                       });
//                       Navigator.pop(context);
//                     },
//                     activeColor: const Color(0xFF17375E),
//                   ),
//                   title: Text(filter),
//                   onTap: () {
//                     setState(() {
//                       _selectedFilter = filter;
//                       _applyFilters();
//                     });
//                     Navigator.pop(context);
//                   },
//                 )),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   void _showSortOptions() {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) {
//         return Container(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(
//                 'Sort Documents',
//                 style: GoogleFonts.poppins(
//                   fontSize: 20,
//                   fontWeight: FontWeight.w600,
//                   color: const Color(0xFF17375E),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               ListTile(
//                 leading: const Icon(Icons.access_time, color: Color(0xFF17375E)),
//                 title: const Text('Recent First'),
//                 onTap: () {
//                   setState(() {
//                     _documents.sort((a, b) => b.uploadDate!.compareTo(a.uploadDate!));
//                     _applyFilters();
//                   });
//                   Navigator.pop(context);
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.sort_by_alpha, color: Color(0xFF17375E)),
//                 title: const Text('Name A-Z'),
//                 onTap: () {
//                   setState(() {
//                     _documents.sort((a, b) => a.name.compareTo(b.name));
//                     _applyFilters();
//                   });
//                   Navigator.pop(context);
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.person, color: Color(0xFF17375E)),
//                 title: const Text('Client Name'),
//                 onTap: () {
//                   setState(() {
//                     _documents.sort((a, b) => a.client.compareTo(b.client));
//                     _applyFilters();
//                   });
//                   Navigator.pop(context);
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.storage, color: Color(0xFF17375E)),
//                 title: const Text('Size (Large to Small)'),
//                 onTap: () {
//                   setState(() {
//                     _documents.sort((a, b) {
//                       final sizeA = _parseSize(a.size);
//                       final sizeB = _parseSize(b.size);
//                       return sizeB.compareTo(sizeA);
//                     });
//                     _applyFilters();
//                   });
//                   Navigator.pop(context);
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   double _parseSize(String sizeString) {
//     final regex = RegExp(r'(\d+\.?\d*)\s*(MB|KB|GB)');
//     final match = regex.firstMatch(sizeString);
//     if (match != null) {
//       final number = double.parse(match.group(1)!);
//       final unit = match.group(2)!;
//       switch (unit) {
//         case 'GB':
//           return number * 1024 * 1024;
//         case 'MB':
//           return number * 1024;
//         case 'KB':
//           return number;
//         default:
//           return number;
//       }
//     }
//     return 0.0;
//   }
//
//   void _applyFilters() {
//     List<Document> filtered = _documents;
//
//     // Apply search filter
//     if (_searchQuery.isNotEmpty) {
//       filtered = filtered.where((doc) =>
//       doc.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
//           doc.client.toLowerCase().contains(_searchQuery.toLowerCase()) ||
//           (doc.caseId?.toLowerCase().contains(_searchQuery.toLowerCase()) ??
//               false)).toList();
//     }
//
//     // Apply type filter
//     if (_selectedFilter != 'All') {
//       filtered = filtered.where((doc) {
//         switch (_selectedFilter) {
//           case 'Recent':
//             return doc.uploadDate!
//                 .isAfter(DateTime.now().subtract(const Duration(days: 7)));
//           case 'Case Files':
//             return doc.name.toLowerCase().contains('case') ||
//                 doc.name.toLowerCase().contains('court');
//           case 'Contracts':
//             return doc.name.toLowerCase().contains('contract') ||
//                 doc.fileType == 'docx';
//           case 'Evidence':
//             return doc.name.toLowerCase().contains('evidence') ||
//                 doc.name.toLowerCase().contains('photo') ||
//                 doc.name.toLowerCase().contains('witness');
//           case 'Briefs':
//             return doc.name.toLowerCase().contains('brief') ||
//                 doc.name.toLowerCase().contains('legal');
//           case 'PDF':
//             return doc.fileType == 'pdf';
//           case 'Images':
//             return doc.fileType == 'jpg' ||
//                 doc.fileType == 'png' ||
//                 doc.fileType == 'jpeg';
//           default:
//             return true;
//         }
//       }).toList();
//     }
//
//     setState(() {
//       _filteredDocuments = filtered;
//     });
//   }
//
//   void _showSuccessMessage(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: Colors.green,
//         behavior: SnackBarBehavior.floating,
//         duration: const Duration(seconds: 2),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../model/total_case.dart';

class TotalCasesScreen extends StatefulWidget {
  const TotalCasesScreen({super.key});

  @override
  State<TotalCasesScreen> createState() => _TotalCasesScreenState();
}

class _TotalCasesScreenState extends State<TotalCasesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<TotalCaseModel> _allCases = [];
  bool _isLoading = false;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadDummyCases();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Simulating data from your image
  void _loadDummyCases() {
    setState(() {
      _isLoading = true;
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _allCases = [
          // 10-06-2024 MONDAY
          TotalCaseModel(
            id: 'C001',
            title: 'UBL vs Malik Waseem',
            court: 'BCI',
            status: 'Case Law',
            hearingDate: DateTime(2024, 6, 10),
          ),
          // 11-06-2024 TUESDAY
          TotalCaseModel(
            id: 'C002',
            title: 'Bilal Ahmad vs Bok',
            court: 'BCI',
            status: 'Reply 110',
            assignedTo: 'MUZAFFAR',
            hearingDate: DateTime(2024, 6, 11),
          ),
          // 12-06-2024 WEDNESDAY
          TotalCaseModel(
            id: 'C003',
            title: 'NBP vs U er Hayyat',
            court: 'BCI',
            status: 'Payment',
            assignedTo: 'ZUBAIR',
            hearingDate: DateTime(2024, 6, 12),
          ),
          TotalCaseModel(
            id: 'C004',
            title: 'Meezan Bank vs Shujabad Weaving',
            court: 'BCI',
            status: 'For Argument',
            hearingDate: DateTime(2024, 6, 12),
          ),
          TotalCaseModel(
            id: 'C005',
            title: 'NBP vs Jameel Ahmad',
            court: 'BCI',
            status: 'Withdraw',
            hearingDate: DateTime(2024, 6, 12),
          ),
          TotalCaseModel(
            id: 'C006',
            title: 'HBL vs Khurram James',
            court: 'BCI',
            status: 'Report',
            hearingDate: DateTime(2024, 6, 12),
          ),
          TotalCaseModel(
            id: 'C007',
            title: 'NIB vs M Adrees',
            court: 'BCI',
            status: 'Report Warrant',
            hearingDate: DateTime(2024, 6, 12),
          ),
          // 13-06-2024 THURSDAY
          TotalCaseModel(
            id: 'C008',
            title: 'ZTBL vs Laal Bibi',
            court: 'BCI',
            status: 'Pending',
            hearingDate: DateTime(2024, 6, 13),
          ),
          TotalCaseModel(
            id: 'C009',
            title: 'Bank Alfalah vs Asif',
            court: 'BCI',
            status: 'For Argument',
            hearingDate: DateTime(2024, 6, 13),
          ),
          // 14-06-2024 FRIDAY
          TotalCaseModel(
            id: 'C010',
            title: 'HBL vs Shasta Rehan',
            court: 'BCI',
            status: 'Execution',
            hearingDate: DateTime(2024, 6, 14),
          ),
          TotalCaseModel(
            id: 'C011',
            title: 'UBL vs M Adnan',
            court: 'BCI',
            status: 'Application Reply',
            assignedTo: 'ONLY WATCH',
            hearingDate: DateTime(2024, 6, 14),
          ),
        ];
        _isLoading = false;
      });
    });
  }

  // Filter logic for Tabs
  List<TotalCaseModel> _getFilteredCases(int tabIndex) {
    List<TotalCaseModel> filtered = List.from(_allCases);

    // Apply Search
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((c) =>
      c.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          c.status.toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }

    DateTime now = DateTime(2024, 6, 12); // Simulating "Today" as per your image date
    // In a real app, use: DateTime now = DateTime.now();

    switch (tabIndex) {
      case 0: // Total (All)
        return filtered;
      case 1: // This Week
      // Simple logic: within next 7 days or current week
        final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
        final endOfWeek = startOfWeek.add(const Duration(days: 6));
        return filtered.where((c) =>
        c.hearingDate.isAfter(startOfWeek.subtract(const Duration(days: 1))) &&
            c.hearingDate.isBefore(endOfWeek.add(const Duration(days: 1)))
        ).toList();
      case 2: // Active
        return filtered.where((c) => c.isActive).toList();
      case 3: // By Month
        return filtered.where((c) =>
        c.hearingDate.month == now.month && c.hearingDate.year == now.year
        ).toList();
      default:
        return filtered;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Total Cases',
          style: GoogleFonts.nunito(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF17375E),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: _showSearchDialog,
          ),
          IconButton(
            icon: const Icon(Icons.calendar_month, color: Colors.white),
            onPressed: () {}, // Date picker action
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600),
          unselectedLabelColor: Colors.white70,
          labelColor: Colors.white,
          isScrollable: true, // Allows tabs to scroll if text is long
          tabs: const [
            Tab(text: "Total"),
            Tab(text: "This Week"),
            Tab(text: "Active"),
            Tab(text: "By Month"),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
        controller: _tabController,
        children: [
          _buildCaseScheduleList(0),
          _buildCaseScheduleList(1),
          _buildCaseScheduleList(2),
          _buildCaseScheduleList(3),
        ],
      ),
      // floatingActionButton: FloatingActionButton.extended(
      //   onPressed: _showAddCaseDialog,
      //   backgroundColor: const Color(0xFF17375E),
      //   icon: const Icon(Icons.cases_rounded, color: Colors.white),
      //   label: const Text(
      //     'Add Case',
      //     style: TextStyle(color: Colors.white),
      //   ),
      // ),
    );
  }

  // -----------------------------------------
  // 3. The Grouped Schedule Builder
  // -----------------------------------------
  Widget _buildCaseScheduleList(int tabIndex) {
    final cases = _getFilteredCases(tabIndex);

    if (cases.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.event_busy, size: 60, color: Colors.grey[400]),
            const SizedBox(height: 10),
            Text(
              "No cases found",
              style: GoogleFonts.poppins(color: Colors.grey[600]),
            )
          ],
        ),
      );
    }

    // Sort by date
    cases.sort((a, b) => a.hearingDate.compareTo(b.hearingDate));

    // Group by Date
    Map<String, List<TotalCaseModel>> grouped = {};
    for (var c in cases) {
      String key = DateFormat('dd-MM-yyyy EEEE').format(c.hearingDate).toUpperCase();
      if (!grouped.containsKey(key)) {
        grouped[key] = [];
      }
      grouped[key]!.add(c);
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 80),
      itemCount: grouped.length,
      itemBuilder: (context, index) {
        String dateKey = grouped.keys.elementAt(index);
        List<TotalCaseModel> dailyCases = grouped[dateKey]!;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Date Header (mimicking the image)
            Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              margin: const EdgeInsets.only(top: 15, bottom: 5),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                border: Border(
                  top: BorderSide(color: Colors.grey.shade300),
                  bottom: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              child: Text(
                dateKey,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF17375E),
                ),
              ),
            ),
            // List of cases for this date
            ...dailyCases.map((c) => _buildCaseItem(c)).toList(),
          ],
        );
      },
    );
  }

  // Individual Case Row Item
  Widget _buildCaseItem(TotalCaseModel TotalCaseModel) {
    return InkWell(
      onTap: () => _viewCaseDetails(TotalCaseModel),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Date/Icon column
            Column(
              children: [
                const SizedBox(height: 2),
                Text(
                  DateFormat('dd-MMM').format(TotalCaseModel.hearingDate),
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Icon(Icons.gavel, size: 16, color: const Color(0xFF17375E)),
              ],
            ),
            const SizedBox(width: 12),
            // Main Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    TotalCaseModel.title,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _buildTag(TotalCaseModel.court, Colors.blue.shade50, Colors.blue.shade800),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          TotalCaseModel.status,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.grey[800],
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            // Right Side (Person Assigned)
            if (TotalCaseModel.assignedTo != null)
              Container(
                constraints: const BoxConstraints(maxWidth: 80),
                padding: const EdgeInsets.only(left: 8),
                child: Text(
                  TotalCaseModel.assignedTo!,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF17375E),
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String text, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: fg,
        ),
      ),
    );
  }

  // -----------------------------------------
  // 4. Actions & Dialogs
  // -----------------------------------------

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Search Cases'),
          content: TextField(
            decoration: const InputDecoration(
              hintText: 'Case name or status...',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (val) {
              setState(() {
                _searchQuery = val;
              });
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() { _searchQuery = ''; });
                Navigator.pop(context);
              },
              child: const Text('Clear'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF17375E)),
              child: const Text('Done'),
            ),
          ],
        );
      },
    );
  }

  void _showAddCaseDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 20, right: 20, top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add New Case',
                style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Case Title (e.g. UBL vs XYZ)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        labelText: 'Court (e.g. BCI)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        labelText: 'Date',
                        suffixIcon: Icon(Icons.calendar_today),
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Current Status',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    // Add logic to insert case
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF17375E),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text('Save Case'),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  void _viewCaseDetails(TotalCaseModel TotalCaseModel) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
            TotalCaseModel.title,
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _detailRow("Date", DateFormat('dd MMM yyyy').format(TotalCaseModel.hearingDate)),
            _detailRow("Court", TotalCaseModel.court),
            _detailRow("Status", TotalCaseModel.status),
            if (TotalCaseModel.assignedTo != null)
              _detailRow("Assigned", TotalCaseModel.assignedTo!),
            const SizedBox(height: 15),
            const Divider(),
            const Text("Notes:", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text("Prepare arguments for the hearing."),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF17375E)),
            child: const Text("Update Status"),
          )
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              "$label:",
              style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF17375E)),
            ),
          ),
        ],
      ),
    );
  }
}