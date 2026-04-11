import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import 'daily_clip_screen.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  Set<int> _watchedDays = {};
  final int _year = DateTime.now().year;

  final List<String> _monthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  final List<String> _weekdays = ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'];

  @override
  void initState() {
    super.initState();
    _loadWatchedDays();
  }

  Future<void> _loadWatchedDays() async {
    // TODO: remove test data.
    await StorageService.markDayWatched(1);
    await StorageService.markDayWatched(2);
    final watched = await StorageService.getWatchedDays();
    setState(() => _watchedDays = watched);
  }

  // Returns the day-of-year (1-365) for a given month and day
  int _dayOfYear(int month, int day) {
    return DateTime(
          _year,
          month,
          day,
        ).difference(DateTime(_year, 1, 1)).inDays +
        1;
  }

  // Returns how many days are in a given month
  int _daysInMonth(int month) {
    return DateTime(_year, month + 1, 0).day;
  }

  // Returns the weekday index (0=Sun) of the first day of the month
  int _firstWeekdayOfMonth(int month) {
    return DateTime(_year, month, 1).weekday % 7;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.grey[900],
        foregroundColor: Colors.white,
        title: const Text('Browse All Clips'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: 13, // 1 header + 12 months
        itemBuilder: (context, index) {
          if (index == 0) {
            return const Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: Text(
                'Red circles represent days watched',
                style: TextStyle(color: Colors.red, fontSize: 13),
              ),
            );
          }
          return _buildMonth(index);
        },
      ),
    );
  }

  Widget _buildMonth(int month) {
    final daysInMonth = _daysInMonth(month);
    final firstWeekday = _firstWeekdayOfMonth(month);
    final today = DateTime.now();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        // Month header
        Text(
          '${_monthNames[month - 1]} $_year',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        // Weekday labels
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: _weekdays
              .map(
                (d) => SizedBox(
                  width: 36,
                  child: Text(
                    d,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 4),
        // Day grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            childAspectRatio: 1,
          ),
          itemCount: firstWeekday + daysInMonth,
          itemBuilder: (context, index) {
            // Empty cells before the first day
            if (index < firstWeekday) return const SizedBox();

            final day = index - firstWeekday + 1;
            final dayNum = _dayOfYear(month, day);
            final isWatched = _watchedDays.contains(dayNum);
            final isToday = today.month == month && today.day == day;
            final isFuture = DateTime(_year, month, day).isAfter(today);

            return GestureDetector(
              onTap: isFuture
                  ? null
                  : () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DailyClipScreen(dayOfYear: dayNum),
                      ),
                    ),
              child: _buildDayCell(day, isWatched, isToday, isFuture),
            );
          },
        ),
        const Divider(color: Colors.grey),
      ],
    );
  }

  Widget _buildDayCell(int day, bool isWatched, bool isToday, bool isFuture) {
    Color bgColor = Colors.transparent;
    Color textColor = Colors.white54;
    FontWeight fontWeight = FontWeight.normal;

    if (isWatched) {
      bgColor = Colors.red;
      textColor = Colors.white;
      fontWeight = FontWeight.bold;
    } else if (isToday) {
      bgColor = const Color.fromARGB(255, 16, 66, 132);
      textColor = Colors.white;
      fontWeight = FontWeight.bold;
    } else if (!isFuture) {
      // Past day, not watched
      textColor = Colors.white;
    }

    return Container(
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
      child: Center(
        child: Text(
          '$day',
          style: TextStyle(
            color: textColor,
            fontSize: 13,
            fontWeight: fontWeight,
          ),
        ),
      ),
    );
  }
}
