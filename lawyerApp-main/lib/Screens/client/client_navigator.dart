import 'package:flutter/material.dart';

import 'client_home_screen.dart';
import 'message_screen.dart';
import 'my_cases_screen.dart';
import 'my_document_screen.dart';
import 'notification_screen.dart';


class ClientNavigator extends StatefulWidget {
  const ClientNavigator({super.key});

  @override
  State<ClientNavigator> createState() => _ClientNavigatorState();
}

class _ClientNavigatorState extends State<ClientNavigator> {
  int _selectedIndex = 0;

  static final List<Widget> _screens = [
    const ClientHomeScreen(),
    const MyCasesScreen(),
    const MyDocumentsScreen(),
    const MessagesScreen(),
    const NotificationsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: _selectedIndex == 3 // Messages tab
          ? FloatingActionButton(
        onPressed: () {
          // Start new conversation
        },
        backgroundColor: const Color(0xFF17375E),
        child: const Icon(Icons.message, color: Colors.white),
      )
          : null,
    );
  }

  BottomNavigationBar _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: _onItemTapped,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: const Color(0xFF17375E),
      unselectedItemColor: Colors.grey[600],
      selectedLabelStyle: const TextStyle(fontSize: 12),
      unselectedLabelStyle: const TextStyle(fontSize: 12),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.gavel_outlined),
          activeIcon: Icon(Icons.gavel),
          label: 'My Cases',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.folder_outlined),
          activeIcon: Icon(Icons.folder),
          label: 'Documents',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.chat_outlined),
          activeIcon: Icon(Icons.chat),
          label: 'Messages',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.notifications_outlined),
          activeIcon: Icon(Icons.notifications),
          label: 'Alerts',
        ),
      ],
    );
  }
}