import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  final List<MessageThread> _threads = [
    MessageThread(
      id: '1',
      lawyerName: 'Adv. David Miller',
      lawyerSpecialization: 'Civil Law Expert',
      lastMessage: 'I\'ve reviewed the contract and have some suggestions...',
      timestamp: '10:30 AM',
      unreadCount: 2,
      isOnline: true,
    ),
    MessageThread(
      id: '2',
      lawyerName: 'Adv. Sarah Johnson',
      lawyerSpecialization: 'Criminal Defense',
      lastMessage: 'The hearing has been rescheduled to next Monday',
      timestamp: 'Yesterday',
      unreadCount: 0,
      isOnline: false,
    ),
    MessageThread(
      id: '3',
      lawyerName: 'Legal Assistant Team',
      lawyerSpecialization: 'Document Processing',
      lastMessage: 'Your documents have been submitted to the court',
      timestamp: '2 days ago',
      unreadCount: 0,
      isOnline: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title:  Text('Messages',style: GoogleFonts.nunito(
          color: Colors.white
        ),),
        backgroundColor: const Color(0xFF17375E),
        actions: [
          IconButton(
            icon: const Icon(Icons.search,color: Colors.white),
            onPressed: () {
              // Search messages
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // New message button
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              onPressed: _startNewMessage,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17375E),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.message, color: Colors.white),
              label: const Text(
                'New Message',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),

          // Message threads
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _threads.length,
              itemBuilder: (context, index) {
                final thread = _threads[index];
                return _buildMessageThread(thread);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageThread(MessageThread thread) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Stack(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: const Color(0xFF17375E),
              child: Text(
                thread.lawyerName.split(' ').map((n) => n[0]).join(),
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            if (thread.isOnline)
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
          ],
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                thread.lawyerName,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF17375E),
                ),
              ),
            ),
            Text(
              thread.timestamp,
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
            const SizedBox(height: 4),
            Text(
              thread.lawyerSpecialization,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    overflow: TextOverflow.ellipsis,
                    thread.lastMessage,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                    maxLines: 1,
                  ),
                ),
                if (thread.unreadCount > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      thread.unreadCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
        onTap: () => _openChat(thread),
      ),
    );
  }

  void _startNewMessage() {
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
                'New Message',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF17375E),
                ),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFF17375E),
                  child: Icon(Icons.person_add, color: Colors.white),
                ),
                title: const Text('Message to Lawyer'),
                subtitle: const Text('Send message to your assigned lawyer'),
                onTap: () {
                  Navigator.pop(context);
                  // Navigate to lawyer selection
                },
              ),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.green,
                  child: Icon(Icons.support_agent, color: Colors.white),
                ),
                title: const Text('Legal Support'),
                subtitle: const Text('Contact legal support team'),
                onTap: () {
                  Navigator.pop(context);
                  // Navigate to support
                },
              ),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.orange,
                  child: Icon(Icons.group, color: Colors.white),
                ),
                title: const Text('Group Chat'),
                subtitle: const Text('Start chat with multiple lawyers'),
                onTap: () {
                  Navigator.pop(context);
                  // Navigate to group chat
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _openChat(MessageThread thread) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatScreen(thread: thread),
      ),
    );
  }
}

class MessageThread {
  final String id;
  final String lawyerName;
  final String lawyerSpecialization;
  final String lastMessage;
  final String timestamp;
  final int unreadCount;
  final bool isOnline;

  MessageThread({
    required this.id,
    required this.lawyerName,
    required this.lawyerSpecialization,
    required this.lastMessage,
    required this.timestamp,
    required this.unreadCount,
    required this.isOnline,
  });
}

class ChatScreen extends StatefulWidget {
  final MessageThread thread;

  const ChatScreen({super.key, required this.thread});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<ChatMessage> _messages = [
    ChatMessage(
      text: 'Hello, I have a question about my case hearing.',
      isSentByMe: true,
      time: '10:25 AM',
    ),
    ChatMessage(
      text: 'Hello John, I\'ve reviewed the contract and have some suggestions for the upcoming hearing.',
      isSentByMe: false,
      time: '10:30 AM',
    ),
    ChatMessage(
      text: 'Could you please share the updated documents?',
      isSentByMe: true,
      time: '10:32 AM',
    ),
    ChatMessage(
      text: 'Sure, I\'ll upload them to your case folder shortly.',
      isSentByMe: false,
      time: '10:35 AM',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF17375E),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.thread.lawyerName,
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              widget.thread.lawyerSpecialization,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.call),
            onPressed: () {
              // Make a call
            },
          ),
          IconButton(
            icon: const Icon(Icons.videocam),
            onPressed: () {
              // Start video call
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Chat header
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.grey[50],
            child: Row(
              children: [
                const Icon(Icons.info, size: 16, color: Colors.blue),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'All messages are encrypted and secure',
                    style: TextStyle(fontSize: 12, color: Colors.blue),
                  ),
                ),
                Text(
                  'Case: CL-2024-001',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF17375E),
                  ),
                ),
              ],
            ),
          ),

          // Messages
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              reverse: true,
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[_messages.length - 1 - index];
                return _buildMessageBubble(message);
              },
            ),
          ),

          // Message input
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.attach_file, color: Color(0xFF17375E)),
                  onPressed: () {
                    // Attach file
                  },
                ),
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Type your message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.grey[100],
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Color(0xFF17375E)),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment:
        message.isSentByMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!message.isSentByMe)
            const CircleAvatar(
              radius: 15,
              backgroundColor: Color(0xFF17375E),
              child: Icon(Icons.person, size: 16, color: Colors.white),
            ),
          const SizedBox(width: 8),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: message.isSentByMe
                    ? const Color(0xFF17375E)
                    : Colors.grey[100],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.text,
                    style: TextStyle(
                      color: message.isSentByMe ? Colors.white : Colors.black,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message.time,
                    style: TextStyle(
                      color: message.isSentByMe
                          ? Colors.white70
                          : Colors.grey[600],
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (message.isSentByMe) const SizedBox(width: 30),
        ],
      ),
    );
  }

  void _sendMessage() {
    if (_messageController.text.trim().isNotEmpty) {
      setState(() {
        _messages.add(ChatMessage(
          text: _messageController.text,
          isSentByMe: true,
          time: 'Now',
        ));
        _messageController.clear();
      });
    }
  }
}

class ChatMessage {
  final String text;
  final bool isSentByMe;
  final String time;

  ChatMessage({
    required this.text,
    required this.isSentByMe,
    required this.time,
  });
}