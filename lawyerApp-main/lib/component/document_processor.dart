import 'dart:io';
import 'dart:typed_data';

import 'package:docx_to_text/docx_to_text.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:path/path.dart' as p;
import 'package:syncfusion_flutter_pdf/pdf.dart';

class AdvancedDocumentProcessor {
  // ---------------------------
  // File Info
  // ---------------------------
  String getFileType(String filePath) {
    final ext = p.extension(filePath).toLowerCase();
    switch (ext) {
      case '.pdf':
        return 'PDF Document';
      case '.docx':
        return 'Word Document (DOCX)';
      case '.doc':
        return 'Word Document (DOC)';
      case '.txt':
        return 'Text File';
      case '.jpg':
      case '.jpeg':
        return 'JPEG Image';
      case '.png':
        return 'PNG Image';
      default:
        return 'Unknown';
    }
  }

  String getFileSize(File file) {
    try {
      final size = file.lengthSync();
      if (size < 1024) return '${size}B';
      if (size < 1024 * 1024) return '${(size / 1024).toStringAsFixed(1)}KB';
      return '${(size / (1024 * 1024)).toStringAsFixed(1)}MB';
    } catch (_) {
      return 'Unknown size';
    }
  }

  // ---------------------------
  // MAIN: Text Extraction
  // ---------------------------
  Future<String> extractTextFromFile(File file) async {
    final ext = p.extension(file.path).toLowerCase();

    try {
      if (ext == '.txt') {
        return (await file.readAsString()).trim();
      }

      if (ext == '.docx') {
        final bytes = await file.readAsBytes();
        return docxToText(bytes).trim();
      }

      if (ext == '.doc') {
        // Legacy DOC is not supported in pure Dart reliably.
        // Better: Convert DOC -> DOCX/TXT before uploading.
        return '';
      }

      if (ext == '.pdf') {
        return await _extractPdfText(file);
      }

      if (ext == '.png' || ext == '.jpg' || ext == '.jpeg') {
        return await _extractImageOcr(file);
      }

      // fallback try as plain text
      return (await file.readAsString()).trim();
    } catch (_) {
      return '';
    }
  }

  // ---------------------------
  // PDF: Extract text (Syncfusion)
  // ---------------------------
  Future<String> _extractPdfText(File pdfFile) async {
    try {
      final Uint8List bytes = await pdfFile.readAsBytes();
      final PdfDocument document = PdfDocument(inputBytes: bytes);

      // Extract all text
      final String text = PdfTextExtractor(document).extractText() ?? '';
      document.dispose();

      final cleaned = text.trim();

      // If PDF is scanned image-based, extracted text can be empty
      if (cleaned.isEmpty) {
        return '';
      }

      return cleaned;
    } catch (_) {
      return '';
    }
  }

  // ---------------------------
  // Image OCR (MLKit)
  // ---------------------------
  Future<String> _extractImageOcr(File imageFile) async {
    final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
    try {
      final input = InputImage.fromFile(imageFile);
      final result = await recognizer.processImage(input);
      return result.text.trim();
    } finally {
      await recognizer.close();
    }
  }
}
