import 'package:flutter/material.dart';
import '../model/document_model.dart';

class DocumentItem extends StatelessWidget {
  final Document document;
  final VoidCallback? onTap;
  final VoidCallback? onMoreTap;

  const DocumentItem({
    super.key,
    required this.document,
    this.onTap,
    this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 8),
      leading: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: const Color(0xFF17375E).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: _getFileIcon(document.name),
        ),
      ),
      title: Text(
        document.name,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          Text(
            'Client: ${document.client}',
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 2),
          Text(
            'Uploaded: ${document.uploaded} • ${document.size}',
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
      trailing: IconButton(
        icon: const Icon(Icons.more_vert, size: 20, color: Colors.grey),
        onPressed: onMoreTap,
      ),
      onTap: onTap,
    );
  }

  Widget _getFileIcon(String fileName) {
    if (fileName.toLowerCase().endsWith('.pdf')) {
      return const Icon(
        Icons.picture_as_pdf,
        color: Colors.red,
        size: 24,
      );
    } else if (fileName.toLowerCase().endsWith('.doc') ||
        fileName.toLowerCase().endsWith('.docx')) {
      return const Icon(
        Icons.description,
        color: Colors.blue,
        size: 24,
      );
    } else if (fileName.toLowerCase().endsWith('.jpg') ||
        fileName.toLowerCase().endsWith('.png') ||
        fileName.toLowerCase().endsWith('.jpeg')) {
      return const Icon(
        Icons.image,
        color: Colors.green,
        size: 24,
      );
    } else {
      return const Icon(
        Icons.insert_drive_file,
        color: Color(0xFF17375E),
        size: 24,
      );
    }
  }
}