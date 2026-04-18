import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title:  Text('Calendar',style: GoogleFonts.nunito(),),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_alarm),
            onPressed: () {
              // Add new hearing/event
            },
          ),
        ],
      ),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _focusedDay,
            calendarFormat: _calendarFormat,
            selectedDayPredicate: (day) {
              return isSameDay(_selectedDay, day);
            },
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            onFormatChanged: (format) {
              setState(() {
                _calendarFormat = format;
              });
            },
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },
            eventLoader: (day) {
              // Return events for this day
              return [];
            },
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                ListTile(
                  leading: Icon(Icons.gavel, color: Color(0xFF17375E)),
                  title: Text('Hearing: Ahmed vs nafay'),
                  subtitle: Text('10:00 AM - District Court'),
                  trailing: Text('Today'),
                ),
                ListTile(
                  leading: Icon(Icons.meeting_room, color: Color(0xFF17375E)),
                  title: Text('Client Meeting: Bilal'),
                  subtitle: Text('2:00 PM - Office'),
                  trailing: Text('Tomorrow'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}