import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../model/ai_suggestion_model.dart';

class AISuggestionCard extends StatelessWidget {
  final AISuggestion suggestion;
  final VoidCallback onTap;

  const AISuggestionCard({
    Key? key,
    required this.suggestion,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
          border: Border.all(
            color: _getBorderColor(suggestion.type),
            width: 1,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon based on type
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _getBackgroundColor(suggestion.type),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _getIcon(suggestion.type),
                  color: _getIconColor(suggestion.type),
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),

              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            suggestion.title,
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF17375E),
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getTagColor(suggestion.type),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            suggestion.type,
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      suggestion.description,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getConfidenceColor(suggestion.confidence!),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.verified,
                                size: 12,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${suggestion.confidence} confidence',
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 5),
                        if (suggestion.source != null)
                          Text(
                            'Source: ${suggestion.source}',
                            style: GoogleFonts.poppins(
                              fontSize: 7,
                              color: Colors.grey,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getBorderColor(String type) {
    switch (type.toLowerCase()) {
      case 'strategy':
        return Colors.blue.withOpacity(0.3);
      case 'case law':
        return Colors.green.withOpacity(0.3);
      case 'statute':
        return Colors.orange.withOpacity(0.3);
      case 'evidence':
        return Colors.purple.withOpacity(0.3);
      case 'risk':
        return Colors.red.withOpacity(0.3);
      case 'entities':
        return Colors.teal.withOpacity(0.3);
      case 'analysis':
        return Colors.indigo.withOpacity(0.3);
      default:
        return Colors.grey.withOpacity(0.3);
    }
  }

  Color _getBackgroundColor(String type) {
    switch (type.toLowerCase()) {
      case 'strategy':
        return Colors.blue.withOpacity(0.1);
      case 'case law':
        return Colors.green.withOpacity(0.1);
      case 'statute':
        return Colors.orange.withOpacity(0.1);
      case 'evidence':
        return Colors.purple.withOpacity(0.1);
      case 'risk':
        return Colors.red.withOpacity(0.1);
      case 'entities':
        return Colors.teal.withOpacity(0.1);
      case 'analysis':
        return Colors.indigo.withOpacity(0.1);
      default:
        return Colors.grey.withOpacity(0.1);
    }
  }

  Color _getTagColor(String type) {
    switch (type.toLowerCase()) {
      case 'strategy':
        return Colors.blue;
      case 'case law':
        return Colors.green;
      case 'statute':
        return Colors.orange;
      case 'evidence':
        return Colors.purple;
      case 'risk':
        return Colors.red;
      case 'entities':
        return Colors.teal;
      case 'analysis':
        return Colors.indigo;
      default:
        return Colors.grey;
    }
  }

  Color _getIconColor(String type) {
    switch (type.toLowerCase()) {
      case 'strategy':
        return Colors.blue;
      case 'case law':
        return Colors.green;
      case 'statute':
        return Colors.orange;
      case 'evidence':
        return Colors.purple;
      case 'risk':
        return Colors.red;
      case 'entities':
        return Colors.teal;
      case 'analysis':
        return Colors.indigo;
      default:
        return Colors.grey;
    }
  }

  Color _getConfidenceColor(String confidence) {
    final numericConfidence = int.tryParse(
      confidence.replaceAll('%', '').trim(),
    ) ?? 0;

    if (numericConfidence >= 90) return Colors.green;
    if (numericConfidence >= 80) return Colors.lightGreen;
    if (numericConfidence >= 70) return Colors.orange;
    return Colors.red;
  }

  IconData _getIcon(String type) {
    switch (type.toLowerCase()) {
      case 'strategy':
        return Icons.psychology;
      case 'case law':
        return Icons.gavel;
      case 'statute':
        return Icons.book;
      case 'evidence':
        return Icons.fact_check;
      case 'risk':
        return Icons.warning;
      case 'entities':
        return Icons.people;
      case 'analysis':
        return Icons.analytics;
      case 'classification':
        return Icons.category;
      default:
        return Icons.lightbulb;
    }
  }
}