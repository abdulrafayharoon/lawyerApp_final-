import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

import '../../component/ai_suggestion_card.dart';
import '../../component/document_processor.dart';
import '../../model/ai_suggestion_model.dart';
import 'package:lawyer_app/services/api_key_services.dart';

class AiAnalysisScreen extends StatefulWidget {
  const AiAnalysisScreen({Key? key}) : super(key: key);

  @override
  State<AiAnalysisScreen> createState() => _AiAnalysisScreenState();
}

class _AiAnalysisScreenState extends State<AiAnalysisScreen> {
  final AIService _aiService = AIService();
  final AdvancedDocumentProcessor _docProcessor = AdvancedDocumentProcessor();

  File? _selectedFile;
  String? _fileName;

  bool _isAnalyzing = false;
  bool _apiKeyValid = true;

  List<AISuggestion> _aiResults = [];
  double _analysisProgress = 0.0;

  String? _extractedText;
  Map<String, dynamic>? _aiAnalysisResult;

  final List<String> _analysisSteps = [
    'Uploading document...',
    'Extracting text content...',
    'Analyzing legal entities...',
    'Generating recommendations...',
  ];
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    _validateApiKey();
  }

  Future<void> _validateApiKey() async {
    final isValid = await _aiService.validateAPIKey();
    if (!mounted) return;
    setState(() => _apiKeyValid = isValid);
    if (!isValid) _showApiKeyError();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new_outlined, color: Colors.white),
        ),
        title: Text('AI Legal Analysis', style: GoogleFonts.nunito(color: Colors.white)),
        backgroundColor: const Color(0xFF17375E),
        actions: [
          if (_aiResults.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.share, color: Colors.white),
              onPressed: _shareResults,
            ),
          IconButton(
            icon: const Icon(Icons.info, color: Colors.white),
            onPressed: _showAnalysisInfo,
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!_apiKeyValid) _buildApiKeyWarning(),

          _buildDocumentSelection(),
          const SizedBox(height: 24),

          if (_selectedFile != null) _buildDocumentInfo(),

          if (_selectedFile != null && !_isAnalyzing && _aiResults.isEmpty && _apiKeyValid)
            _buildAnalyzeButton(),

          if (_isAnalyzing) _buildAnalysisProgress(),

          if (_aiResults.isNotEmpty) _buildAnalysisResults(),

          if (_aiAnalysisResult != null && _aiAnalysisResult!['raw_response'] != null)
            _buildRawAnalysis(),

          if (_aiResults.isEmpty && !_isAnalyzing) _buildTipsSection(),
        ],
      ),
    );
  }

  // ---------------------------
  // Select Document (PDF/TXT/DOCX/IMAGES)
  // ---------------------------
  Future<void> _selectDocument() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['txt', 'pdf', 'docx', 'doc', 'png', 'jpg', 'jpeg'],
      );

      if (result == null || result.files.isEmpty) return;

      final picked = result.files.single;
      if (picked.path == null) return;

      setState(() {
        _selectedFile = File(picked.path!);
        _fileName = picked.name;
        _aiResults.clear();
        _aiAnalysisResult = null;
        _extractedText = null;
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Selected: $_fileName')),
      );
    } catch (e) {
      _showError('Failed to select file: $e');
    }
  }

  // ---------------------------
  // Start Analysis (Extraction + AI)
  // ---------------------------
  Future<void> _startAnalysis() async {
    if (_selectedFile == null || !_apiKeyValid) return;

    setState(() {
      _isAnalyzing = true;
      _analysisProgress = 0.0;
      _currentStep = 0;
      _aiResults.clear();
      _aiAnalysisResult = null;
      _extractedText = null;
    });

    try {
      _setStep(1, 0.25); // Extracting
      _extractedText = await _docProcessor.extractTextFromFile(_selectedFile!);

      // ✅ OCR fallback for images (if text empty)
      if ((_extractedText == null || _extractedText!.trim().isEmpty) && _isImage(_selectedFile!.path)) {
        _extractedText = await _extractTextWithOcr(_selectedFile!);
      }

      // ⚠️ PDF scanned or DOC not supported
      if (_extractedText == null || _extractedText!.trim().isEmpty) {
        final ext = _docProcessor.getFileType(_selectedFile!.path);
        if (ext == 'pdf') {
          throw 'PDF text extract empty. This looks like a scanned PDF. Please upload TXT, or a selectable-text PDF, or convert PDF to TXT.';
        }
        if (ext == 'doc') {
          throw '.DOC format not supported reliably. Please convert to .DOCX or TXT.';
        }
        throw 'No text could be extracted. Try TXT / selectable PDF / clear image.';
      }

      // (Optional debug prints)
      // ignore: avoid_print
      print('🧾 Extracted length: ${_extractedText!.length}');
      // ignore: avoid_print
      print('🧾 Preview: ${_extractedText!.substring(0, _extractedText!.length.clamp(0, 200))}');

      _setStep(2, 0.60); // AI Analysis
      _aiAnalysisResult = await _aiService.analyzeLegalDocument(_extractedText!);

      if ((_aiAnalysisResult ?? {}).containsKey('error')) {
        throw _aiAnalysisResult!['error'];
      }

      _setStep(3, 0.85); // Entities
      final entities = await _aiService.extractLegalEntities(_extractedText!);

      _setStep(3, 0.95); // Build results
      _processAiResults(_aiAnalysisResult ?? {}, entities ?? {});

      _setStep(3, 1.0);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Analysis complete! Found ${_aiResults.length} insights'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 3),
        ),
      );
    } catch (e) {
      _showError('Analysis failed: $e');
    } finally {
      if (!mounted) return;
      setState(() => _isAnalyzing = false);
    }
  }

  void _setStep(int stepIndex, double progress) {
    setState(() {
      _currentStep = stepIndex.clamp(0, _analysisSteps.length - 1);
      _analysisProgress = progress.clamp(0.0, 1.0);
    });
  }

  bool _isImage(String path) {
    final p = path.toLowerCase();
    return p.endsWith('.png') || p.endsWith('.jpg') || p.endsWith('.jpeg');
  }

  Future<String> _extractTextWithOcr(File imageFile) async {
    final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
    try {
      final input = InputImage.fromFile(imageFile);
      final result = await recognizer.processImage(input);
      return result.text.trim();
    } finally {
      await recognizer.close();
    }
  }

  // ---------------------------
  // Process AI Results (robust)
  // ---------------------------
  void _processAiResults(Map<String, dynamic> analysis, Map<String, dynamic> entities) {
    final List<AISuggestion> results = [];
    int idCounter = 1;
    final caseId = 'CASE_${DateTime.now().millisecondsSinceEpoch}';

    void addCard({
      required String title,
      required String description,
      required String type,
      String? confidence,
      String? source,
    }) {
      final d = (description).trim();
      if (d.isEmpty) return;
      results.add(AISuggestion(
        id: (idCounter++).toString(),
        caseId: caseId,
        title: title,
        description: d,
        type: type,
        confidence: (confidence ?? (analysis['confidence']?.toString() ?? '85%')),
        source: source ?? 'AI Legal Analysis',
        generatedAt: DateTime.now(),
      ));
    }

    final caseType = _pick(analysis, ['case_type', 'caseType', 'case']);
    final issues = _pick(analysis, ['legal_issues', 'legalIssues', 'issues']);
    final statutes = _pick(analysis, ['statutes', 'laws', 'relevant_statutes']);
    final strategies = _pick(analysis, ['strategies', 'recommendations', 'recommended_strategies']);
    final risk = _pick(analysis, ['risk', 'risk_assessment']);
    final evidence = _pick(analysis, ['evidence', 'evidence_assessment']);

    addCard(title: 'Case Type Identified', description: caseType, type: 'Classification');
    addCard(title: 'Key Legal Issues', description: issues, type: 'Analysis', confidence: '90%');
    addCard(title: 'Relevant Statutes', description: statutes, type: 'Statute', confidence: '95%');
    addCard(title: 'Recommended Strategies', description: strategies, type: 'Strategy');
    addCard(title: 'Risk Assessment', description: risk, type: 'Risk', confidence: '88%');
    addCard(title: 'Evidence Assessment', description: evidence, type: 'Evidence', confidence: '87%');

    final parties = entities['parties'];
    if (parties is List && parties.isNotEmpty) {
      addCard(
        title: 'Identified Parties',
        description: parties.map((e) => e.toString()).join('\n'),
        type: 'Entities',
        confidence: '92%',
        source: 'Entity Extraction',
      );
    }

    // fallback if AI returned something but keys mismatch
    if (results.isEmpty) {
      addCard(
        title: 'AI Response (Raw)',
        description: analysis['raw_response']?.toString() ?? analysis.toString(),
        type: 'Raw',
        confidence: analysis['confidence']?.toString() ?? '—',
      );
    }

    setState(() => _aiResults = results);
  }

  String _pick(Map<String, dynamic> map, List<String> keys) {
    for (final k in keys) {
      final v = map[k];
      if (v == null) continue;
      final s = v.toString().trim();
      if (s.isNotEmpty) return s;
    }
    return '';
  }

  // ---------------------------
  // UI Widgets (same style)
  // ---------------------------
  Widget _buildApiKeyWarning() {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.orange[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.orange),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning, color: Colors.orange),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('API Key Issue',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.orange[800])),
                Text('Please check your Gemini API key configuration',
                    style: GoogleFonts.poppins(fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentSelection() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.upload_file, size: 30, color: Color(0xFF17375E)),
                const SizedBox(width: 12),
                Text('Upload Legal Document',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF17375E),
                    )),
              ],
            ),
            const SizedBox(height: 16),
            Text('Upload case files, contracts, or legal documents for AI analysis',
                style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600])),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: _selectDocument,
              child: Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: const Color(0xFF17375E).withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF17375E).withOpacity(0.2), width: 2),
                ),
                child: _selectedFile == null
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.cloud_upload, size: 48, color: Color(0xFF17375E)),
                          const SizedBox(height: 12),
                          Text('Tap to select document',
                              style: GoogleFonts.poppins(fontSize: 16, color: const Color(0xFF17375E))),
                          const SizedBox(height: 8),
                          Text('Supports: TXT, PDF, DOCX, DOC, JPG, PNG',
                              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                          const SizedBox(height: 8),
                          Text('Best: TXT / selectable-text PDF',
                              style: GoogleFonts.poppins(fontSize: 10, color: Colors.green)),
                        ],
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.description, size: 48, color: Colors.green),
                          const SizedBox(height: 12),
                          Text(_fileName ?? 'Selected Document',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF17375E),
                              ),
                              textAlign: TextAlign.center),
                          const SizedBox(height: 8),
                          Text('Ready for analysis', style: GoogleFonts.poppins(fontSize: 12, color: Colors.green)),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: _selectDocument,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF17375E),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            child: Text('Change Document', style: GoogleFonts.nunito(color: Colors.white)),
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentInfo() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(Icons.description, color: Colors.blue[700], size: 40),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_fileName ?? 'Document',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text(
                    'Size: ${_docProcessor.getFileSize(_selectedFile!)} • Type: ${_docProcessor.getFileType(_selectedFile!.path)}',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  if (_extractedText != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text('Extracted: ${_extractedText!.length} chars',
                          style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: () {
                setState(() {
                  _selectedFile = null;
                  _fileName = null;
                  _aiResults.clear();
                  _aiAnalysisResult = null;
                  _extractedText = null;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalyzeButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _startAnalysis,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF17375E),
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.auto_awesome, color: Colors.white),
            const SizedBox(width: 12),
            Text('Analyze with AI',
                style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white)),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalysisProgress() {
    final stepText = (_currentStep >= 0 && _currentStep < _analysisSteps.length)
        ? _analysisSteps[_currentStep]
        : 'Processing...';

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircularProgressIndicator(color: Color(0xFF17375E)),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(stepText,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF17375E),
                      )),
                ),
              ],
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: _analysisProgress,
              backgroundColor: Colors.grey[200],
              color: const Color(0xFF17375E),
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 8),
            Text('Progress: ${(_analysisProgress * 100).toInt()}%',
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalysisResults() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('AI Analysis Results',
            style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600, color: const Color(0xFF17375E))),
        const SizedBox(height: 12),
        ..._aiResults.map((s) => AISuggestionCard(suggestion: s, onTap: () => _viewSuggestionDetails(s))),
      ],
    );
  }

  Widget _buildRawAnalysis() {
    return Card(
      elevation: 2,
      child: ExpansionTile(
        title: const Text('View Detailed Analysis'),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.grey[50],
            child: SingleChildScrollView(
              child: SelectableText(
                (_aiAnalysisResult?['raw_response'] ?? 'No analysis available').toString(),
                style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipsSection() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tips for Best Results',
                style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            const Text('✅ Best: TXT'),
            const Text('✅ PDF: selectable text (not scanned)'),
            const Text('✅ Scanned PDF: convert to TXT or upload images'),
            const Text('✅ DOC: convert to DOCX'),
          ],
        ),
      ),
    );
  }

  // ---------------------------
  // Dialog + Actions
  // ---------------------------
  void _viewSuggestionDetails(AISuggestion suggestion) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(suggestion.title),
        content: SingleChildScrollView(child: Text(suggestion.description)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
        ],
      ),
    );
  }

  void _shareResults() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Share coming soon!')));
  }

  void _showApiKeyError() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('API Key Error'),
        content: const Text('Please check your Gemini API key configuration.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), backgroundColor: Colors.red));
  }

  void _showAnalysisInfo() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('About AI Legal Analysis'),
        content: const Text('Supports TXT/PDF/DOCX + Images OCR. Scanned PDFs may need conversion to TXT.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }
}
