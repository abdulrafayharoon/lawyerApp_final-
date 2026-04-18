import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<NotificationItem> _notifications = [
    NotificationItem(
      id: '1',
      title: 'Upcoming Hearing Reminder',
      message: 'Your hearing for Case CL-2024-001 is scheduled for Monday, 15th Dec 2024 at 10:00 AM',
      type: 'hearing',
      time: 'Today, 9:00 AM',
      isRead: false,
      caseId: 'CL-2024-001',
    ),
    NotificationItem(
      id: '2',
      title: 'Document Uploaded',
      message: 'Your lawyer has uploaded new documents to your case folder',
      type: 'document',
      time: 'Yesterday, 3:30 PM',
      isRead: true,
      caseId: 'CL-2024-001',
    ),
    NotificationItem(
      id: '3',
      title: 'Payment Due',
      message: 'Payment for legal services is due on 20th Dec 2024',
      type: 'payment',
      time: '2 days ago',
      isRead: true,
    ),
    NotificationItem(
      id: '4',
      title: 'Case Update',
      message: 'Your case status has been updated to "Under Review"',
      type: 'case_update',
      time: '3 days ago',
      isRead: true,
      caseId: 'RE-2024-008',
    ),
    NotificationItem(
      id: '5',
      title: 'Meeting Scheduled',
      message: 'Meeting with your lawyer scheduled for Friday, 13th Dec 2024 at 2:00 PM',
      type: 'meeting',
      time: '1 week ago',
      isRead: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title:  Text('Notifications & Alerts',style: GoogleFonts.nunito(
            color: Colors.white
        ),),
        backgroundColor: const Color(0xFF17375E),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list,color: Colors.white),
            onPressed: _showFilterOptions,
          ),
          IconButton(
            icon: const Icon(Icons.check_circle,color: Colors.white),
            onPressed: _markAllAsRead,
          ),
        ],
      ),
      body: _notifications.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final notification = _notifications[index];
          return _buildNotificationCard(notification);
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.notifications_off,
            size: 80,
            color: Color(0xFF17375E),
          ),
          const SizedBox(height: 20),
          Text(
            'No Notifications',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF17375E),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'You\'re all caught up!',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard(NotificationItem notification) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: notification.isRead ? Colors.white : const Color(0xFF17375E).withOpacity(0.05),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: _getNotificationIcon(notification.type),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    notification.title,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF17375E),
                    ),
                  ),
                ),
                if (!notification.isRead)
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              notification.time,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              notification.message,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
            if (notification.caseId != null) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF17375E).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  'Case: ${notification.caseId}',
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: const Color(0xFF17375E),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                if (notification.type == 'hearing')
                  ElevatedButton(
                    onPressed: () => _viewHearingDetails(notification),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'View Details',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                const SizedBox(width: 8),
                if (notification.type == 'document')
                  ElevatedButton(
                    onPressed: () => _viewDocument(notification),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Open Document',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.more_vert, size: 18),
                  onPressed: () => _showNotificationOptions(notification),
                ),
              ],
            ),
          ],
        ),
        onTap: () => _handleNotificationTap(notification),
      ),
    );
  }

  Widget _getNotificationIcon(String type) {
    IconData icon;
    Color color;

    switch (type) {
      case 'hearing':
        icon = Icons.gavel;
        color = Colors.orange;
        break;
      case 'document':
        icon = Icons.description;
        color = Colors.blue;
        break;
      case 'payment':
        icon = Icons.payment;
        color = Colors.green;
        break;
      case 'case_update':
        icon = Icons.update;
        color = Colors.purple;
        break;
      case 'meeting':
        icon = Icons.calendar_today;
        color = Colors.red;
        break;
      default:
        icon = Icons.notifications;
        color = const Color(0xFF17375E);
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }

  void _handleNotificationTap(NotificationItem notification) {
    setState(() {
      notification.isRead = true;
    });

    switch (notification.type) {
      case 'hearing':
        _viewHearingDetails(notification);
        break;
      case 'document':
        _viewDocument(notification);
        break;
      case 'payment':
        _viewPaymentDetails(notification);
        break;
      default:
        _showNotificationDetails(notification);
    }
  }

  void _viewHearingDetails(NotificationItem notification) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hearing Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Case: ${notification.caseId ?? 'N/A'}'),
            const SizedBox(height: 12),
            const Text('Date: Monday, 15th December 2024'),
            const Text('Time: 10:00 AM'),
            const Text('Location: District Court, Room 304'),
            const SizedBox(height: 12),
            const Text(
              'Please arrive 30 minutes early with all required documents.',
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
              _addToCalendar();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF17375E),
            ),
            child: const Text('Add to Calendar'),
          ),
        ],
      ),
    );
  }

  void _viewDocument(NotificationItem notification) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Document Available'),
        content: const Text('New documents have been uploaded to your case folder.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSuccessMessage('Opening documents...');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF17375E),
            ),
            child: const Text('View Documents'),
          ),
        ],
      ),
    );
  }

  void _viewPaymentDetails(NotificationItem notification) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Payment Due'),
        content: const Text('Payment of \$1,500 is due on 20th December 2024.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Remind Me Later'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _makePayment();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
            ),
            child: const Text('Make Payment'),
          ),
        ],
      ),
    );
  }

  void _showNotificationDetails(NotificationItem notification) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(notification.title),
        content: Text(notification.message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showNotificationOptions(NotificationItem notification) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.check, color: Color(0xFF17375E)),
              title: const Text('Mark as Read'),
              onTap: () {
                setState(() {
                  notification.isRead = true;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text('Delete Notification'),
              onTap: () {
                setState(() {
                  _notifications.remove(notification);
                });
                Navigator.pop(context);
                _showSuccessMessage('Notification deleted');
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
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Filter Notifications',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ListTile(
              title: const Text('All Notifications'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              title: const Text('Unread Only'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              title: const Text('Hearings Only'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              title: const Text('Documents Only'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  void _markAllAsRead() {
    setState(() {
      for (var notification in _notifications) {
        notification.isRead = true;
      }
    });
    _showSuccessMessage('All notifications marked as read');
  }

  void _addToCalendar() {
    _showSuccessMessage('Added to calendar');
  }

  void _makePayment() {
    _showSuccessMessage('Redirecting to payment gateway...');
  }

  void _showSuccessMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
      ),
    );
  }
}

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final String type;
  final String time;
  bool isRead;
  final String? caseId;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.time,
    required this.isRead,
    this.caseId,
  });
}