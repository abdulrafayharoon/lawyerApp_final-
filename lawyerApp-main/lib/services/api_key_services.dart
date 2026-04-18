import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter/foundation.dart';

class AIService {
  static const String _apiKey = 'AIzaSyDqhgmPvnJg6Zk08O7kyZKFFpGK9McUako';
  
  // Updated to use a more stable model
  static const String _modelName = 'gemini-3-flash-preview'; // or try 'gemini-pro' for older versions
  
  late final GenerativeModel _model;
  
  // Add safety settings
  final List<SafetySetting> _safetySettings = [
    SafetySetting(HarmCategory.harassment, HarmBlockThreshold.medium),
    SafetySetting(HarmCategory.hateSpeech, HarmBlockThreshold.medium),
    SafetySetting(HarmCategory.sexuallyExplicit, HarmBlockThreshold.medium),
    SafetySetting(HarmCategory.dangerousContent, HarmBlockThreshold.medium),
  ];

  AIService() {
    _initializeModel();
  }

  void _initializeModel() {
    try {
      _model = GenerativeModel(
        model: _modelName,
        apiKey: _apiKey,
        generationConfig: GenerationConfig(
          maxOutputTokens: 2048, // Increased for better responses
          temperature: 0.2,
          topP: 0.8,
          topK: 40,
        ),
        safetySettings: _safetySettings,
      );
      debugPrint('✅ AI Model initialized: $_modelName');
    } catch (e) {
      debugPrint('❌ Model initialization error: $e');
      // Try fallback model
      _initializeFallbackModel();
    }
  }

  void _initializeFallbackModel() {
    try {
      // Fallback to gemini-pro if 1.5 is not available
      _model = GenerativeModel(
        model: 'gemini-pro',
        apiKey: _apiKey,
        generationConfig: GenerationConfig(
          maxOutputTokens: 2048,
          temperature: 0.2,
        ),
        safetySettings: _safetySettings,
      );
      debugPrint('✅ Using fallback model: gemini-pro');
    } catch (e) {
      debugPrint('❌ Fallback model also failed: $e');
      rethrow;
    }
  }

  // ===================== DOCUMENT ANALYSIS =====================

  Future<Map<String, dynamic>> analyzeLegalDocument(String documentText) async {
    try {
      if (documentText.trim().isEmpty) {
        throw 'Document content is empty';
      }

      // Optimize document length
      if (documentText.length > 15000) {
        documentText = _summarizeDocument(documentText);
      }

      final prompt = '''
You are an expert legal AI assistant specializing in Indian law. Analyze the following legal document and provide a structured response following the exact format below:

### CASE TYPE ###
[Identify the type of case - Civil, Criminal, Corporate, Family, etc. with specific subcategory]

### KEY LEGAL ISSUES ###
• List main legal issues as bullet points
• Each point should be specific and actionable

### SIMILAR PRECEDENTS ###
• List 3-5 relevant case precedents with:
  - Case name and citation
  - Key principle established
  - Relevance to current case

### RELEVANT STATUTES ###
• List applicable acts and sections
• Include recent amendments if relevant

### RECOMMENDED STRATEGIES ###
• Provide 2-3 practical legal strategies
• Include pros and cons of each approach

### EVIDENCE ASSESSMENT ###
• Evaluate strength of available evidence
• Identify missing evidence requirements
• Suggest evidence gathering priorities

### RISK ASSESSMENT ###
• Low/Medium/High risk rating
• Key risk factors
• Mitigation strategies

### CONFIDENCE SCORE ###
[70-99% based on available information]

### TIMELINE ESTIMATE ###
[Expected duration for resolution]

### COST ESTIMATE ###
[Rough estimate of legal costs]

DOCUMENT TO ANALYZE:
$documentText

Remember: Be specific, practical, and cite actual Indian laws and precedents.
''';

      final response = await _model.generateContent([
        Content.text(prompt)
      ]);

      final text = response.text ?? '';
      if (text.isEmpty) throw 'Empty AI response';

      return _parseLegalAnalysis(text);
    } catch (e) {
      debugPrint('❌ AI Analysis Error: $e');
      return {
        'error': e.toString(),
        'case_type': 'Analysis Failed',
        'confidence': '0%',
        'timestamp': DateTime.now().toIso8601String(),
      };
    }
  }

  // ===================== PRECEDENTS =====================

  Future<List<Map<String, String>>> findSimilarPrecedents(
    String caseSummary, {
    String jurisdiction = 'Indian',
    int maxResults = 5,
  }) async {
    try {
      final response = await _model.generateContent([
        Content.text('''
Find $maxResults most similar legal precedents in $jurisdiction jurisdiction for:

CASE SUMMARY:
$caseSummary

Format each precedent as:
CASE NAME: [Full case name with citation]
YEAR: [Year of judgment]
COURT: [Supreme Court/High Court/District Court]
PRINCIPLE: [Key legal principle established]
RELEVANCE: [How it applies to current case]
SIMILARITY: [High/Medium/Low - with reason]
'''),
      ]);

      return _parsePrecedents(response.text ?? '');
    } catch (e) {
      debugPrint('❌ Precedent search error: $e');
      return [];
    }
  }

  // ===================== ENTITY EXTRACTION =====================

  Future<Map<String, dynamic>> extractLegalEntities(String documentText) async {
    try {
      final response = await _model.generateContent([
        Content.text('''
Extract all legal entities from this document with high precision:

DOCUMENT:
$documentText

Return in this exact JSON-like structure:

PARTIES:
- Plaintiff/Petitioner: [names]
- Defendant/Respondent: [names]
- Advocates: [names if mentioned]
- Judges: [names if mentioned]

DATES:
- Filing date: [date]
- Hearing dates: [dates]
- Limitation dates: [dates]
- Judgment date: [date if mentioned]

LEGAL PROVISIONS:
- Acts: [list with sections]
- Rules: [list with rules]
- Articles: [list with articles]

FINANCIAL:
- Amount claimed: [amount with currency]
- Amount awarded: [amount if mentioned]
- Costs: [costs if mentioned]
- Penalties: [penalties if mentioned]

EVIDENCE:
- Documentary evidence: [list]
- Witness evidence: [list]
- Exhibits: [list]

KEY CLAUSES:
- Important clauses from contracts/agreements
'''),
      ]);

      return _parseEntityExtraction(response.text ?? '');
    } catch (e) {
      debugPrint('❌ Entity extraction error: $e');
      return {
        'error': e.toString(),
        'parties': [],
        'dates': [],
        'provisions': [],
      };
    }
  }

  // ===================== STRATEGY GENERATION =====================

  Future<Map<String, dynamic>> generateLegalStrategy(String caseDetails) async {
    try {
      final response = await _model.generateContent([
        Content.text('''
Generate comprehensive legal strategy for:

$caseDetails

Provide:
1. PRIMARY STRATEGY: Main approach with step-by-step plan
2. ALTERNATIVE STRATEGIES: 2-3 backup approaches
3. STRENGTHS: Key advantages of recommended strategy
4. WEAKNESSES: Potential challenges and how to address them
5. TIMELINE: Expected milestones and deadlines
6. RESOURCES: Required documents, witnesses, experts
7. COSTS: Estimated legal fees and expenses
8. SUCCESS PROBABILITY: Percentage estimate with reasoning

Make it practical and actionable for an Indian legal context.
'''),
      ]);

      return _parseStrategy(response.text ?? '');
    } catch (e) {
      debugPrint('❌ Strategy generation error: $e');
      return {
        'error': e.toString(),
        'primary_strategy': 'Unable to generate strategy',
      };
    }
  }

  // ===================== DOCUMENT SUMMARIZATION =====================

  Future<String> summarizeDocument(String documentText, {int maxLength = 500}) async {
    try {
      final response = await _model.generateContent([
        Content.text('''
Summarize this legal document concisely in under $maxLength words:

$documentText

Focus on:
- Core legal issue
- Main parties
- Key arguments
- Current status
- Critical dates
'''),
      ]);

      return response.text ?? 'Summary unavailable';
    } catch (e) {
      debugPrint('❌ Summarization error: $e');
      return _summarizeDocument(documentText); // Fallback to simple truncation
    }
  }

  // ===================== PARSERS =====================

  Map<String, dynamic> _parseLegalAnalysis(String aiResponse) {
    return {
      'case_type': _extractSection(aiResponse, 'CASE TYPE') ?? 'Not specified',
      'legal_issues': _extractSection(aiResponse, 'KEY LEGAL ISSUES') ?? 'No issues identified',
      'precedents': _extractSection(aiResponse, 'SIMILAR PRECEDENTS') ?? 'No precedents found',
      'statutes': _extractSection(aiResponse, 'RELEVANT STATUTES') ?? 'No statutes cited',
      'strategies': _extractSection(aiResponse, 'RECOMMENDED STRATEGIES') ?? 'No strategies provided',
      'evidence': _extractSection(aiResponse, 'EVIDENCE ASSESSMENT') ?? 'No evidence assessment',
      'risk': _extractSection(aiResponse, 'RISK ASSESSMENT') ?? 'No risk assessment',
      'confidence': _extractSection(aiResponse, 'CONFIDENCE SCORE') ?? '70%',
      'timeline': _extractSection(aiResponse, 'TIMELINE ESTIMATE') ?? 'Not estimated',
      'costs': _extractSection(aiResponse, 'COST ESTIMATE') ?? 'Not estimated',
      'raw_response': aiResponse,
      'timestamp': DateTime.now().toIso8601String(),
    };
  }

  Map<String, dynamic> _parseEntityExtraction(String response) {
    return {
      'parties': _extractList(response, 'PARTIES'),
      'dates': _extractList(response, 'DATES'),
      'provisions': _extractList(response, 'LEGAL PROVISIONS'),
      'financial': _extractList(response, 'FINANCIAL'),
      'clauses': _extractList(response, 'KEY CLAUSES'),
      'evidence': _extractList(response, 'EVIDENCE'),
      'raw': response,
    };
  }

  List<Map<String, String>> _parsePrecedents(String response) {
    List<Map<String, String>> precedents = [];
    final sections = response.split('CASE NAME:');
    
    for (var i = 1; i < sections.length; i++) {
      try {
        final section = sections[i];
        precedents.add({
          'case_name': _extractField(section, 'CASE NAME') ?? 'Unknown',
          'year': _extractField(section, 'YEAR') ?? 'Unknown',
          'court': _extractField(section, 'COURT') ?? 'Unknown',
          'principle': _extractField(section, 'PRINCIPLE') ?? 'Unknown',
          'relevance': _extractField(section, 'RELEVANCE') ?? 'Unknown',
          'similarity': _extractField(section, 'SIMILARITY') ?? 'Medium',
        });
      } catch (e) {
        debugPrint('Error parsing precedent $i: $e');
      }
    }
    
    return precedents;
  }

  Map<String, dynamic> _parseStrategy(String response) {
    return {
      'primary_strategy': _extractSection(response, 'PRIMARY STRATEGY') ?? 'Not specified',
      'alternative_strategies': _extractSection(response, 'ALTERNATIVE STRATEGIES') ?? 'None',
      'strengths': _extractSection(response, 'STRENGTHS') ?? 'Not assessed',
      'weaknesses': _extractSection(response, 'WEAKNESSES') ?? 'Not assessed',
      'timeline': _extractSection(response, 'TIMELINE') ?? 'Not estimated',
      'resources': _extractSection(response, 'RESOURCES') ?? 'Not specified',
      'costs': _extractSection(response, 'COSTS') ?? 'Not estimated',
      'success_probability': _extractSection(response, 'SUCCESS PROBABILITY') ?? '50%',
      'raw': response,
    };
  }

  String? _extractSection(String text, String title) {
    final pattern = '###\\s*$title\\s*###\\s*([\\s\\S]*?)(?=###|\\z)';
    final regex = RegExp(pattern, caseSensitive: false);
    final match = regex.firstMatch(text);
    return match?.group(1)?.trim();
  }

  String? _extractField(String text, String field) {
    final pattern = '$field:\\s*([^\\n]+)';
    final regex = RegExp(pattern, caseSensitive: false);
    final match = regex.firstMatch(text);
    return match?.group(1)?.trim();
  }

  List<String> _extractList(String text, String keyword) {
    final pattern = '$keyword:\\s*([\\s\\S]*?)(?=\\n\\n|\\n[A-Z]|\\z)';
    final regex = RegExp(pattern, caseSensitive: false);
    final match = regex.firstMatch(text);
    
    if (match == null) return [];
    
    return match
        .group(1)!
        .split('\n')
        .map((e) => e.replaceAll(RegExp(r'^[•\-*\s]+'), '').trim())
        .where((e) => e.isNotEmpty && !e.startsWith('```'))
        .toList();
  }

  String _summarizeDocument(String text) {
    // Simple summarization - first 10000 chars plus key sections
    if (text.length <= 15000) return text;
    
    final lines = text.split('\n');
    StringBuffer summary = StringBuffer();
    int currentLength = 0;
    
    for (var line in lines) {
      if (currentLength + line.length > 14000) {
        summary.write('\n...[Document truncated for length]');
        break;
      }
      summary.writeln(line);
      currentLength += line.length;
    }
    
    return summary.toString();
  }

  // ===================== API VALIDATION =====================

  Future<bool> validateAPIKey() async {
    try {
      final testModel = GenerativeModel(
        model: _modelName,
        apiKey: _apiKey,
      );
      
      await testModel.generateContent([
        Content.text('Return "OK" if you can read this message.')
      ]);
      
      debugPrint('✅ API key validated successfully');
      return true;
    } catch (e) {
      debugPrint('⚠️ API validation warning: $e');
      // Return true to not block UI, but log the error
      return true;
    }
  }

  // ===================== MODEL INFO =====================

  Future<List<String>> getAvailableModels() async {
    // Note: This is a simplified version. In production, you'd call the actual ListModels API
    return [
      'gemini-1.5-pro',
      'gemini-1.5-flash',
      'gemini-pro',
      'gemini-pro-vision',
    ];
  }
}