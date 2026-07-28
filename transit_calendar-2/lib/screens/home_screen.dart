import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import '../models/transit_event.dart';
import '../services/event_service.dart';
import 'add_event_screen.dart';
import 'event_detail_screen.dart';
import 'settings_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  final Function(String) onThemeChanged;
  final VoidCallback onDarkModeToggle;
  final bool isDarkMode;
  final String currentTheme;

  const HomeScreen({
    Key? key,
    required this.onThemeChanged,
    required this.onDarkModeToggle,
    required this.isDarkMode,
    required this.currentTheme,
  }) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late EventService _eventService;
  late DateTime _selectedDate;
  late DateTime _focusedDate;
  List<TransitEvent> _selectedDateEvents = [];
  List<TransitEvent> _allEvents = [];

  @override
  void initState() {
    super.initState();
    _eventService = EventService();
    _selectedDate = DateTime.now();
    _focusedDate = DateTime.now();
    _initializeService();
  }

  Future<void> _initializeService() async {
    await _eventService.init();
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    final events = await _eventService.getEvents();
    setState(() {
      _allEvents = events;
      _updateSelectedDateEvents();
    });
  }

  void _updateSelectedDateEvents() {
    _selectedDateEvents = _allEvents
        .where((event) =>
            event.startTime.year == _selectedDate.year &&
            event.startTime.month == _selectedDate.month &&
            event.startTime.day == _selectedDate.day)
        .toList()
        ..sort((a, b) => a.startTime.compareTo(b.startTime));
  }

  void _onDaySelected(DateTime selectedDate, DateTime focusedDate) {
    setState(() {
      _selectedDate = selectedDate;
      _focusedDate = focusedDate;
      _updateSelectedDateEvents();
    });
  }

  Future<void> _navigateToAddEvent() async {
    final result = await Navigator.push<TransitEvent>(
      context,
      MaterialPageRoute(
        builder: (context) => AddEventScreen(eventService: _eventService),
      ),
    );
    if (result != null) {
      _loadEvents();
    }
  }

  Future<void> _navigateToEventDetail(TransitEvent event) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => EventDetailScreen(
          event: event,
          eventService: _eventService,
        ),
      ),
    );
    if (result ?? false) {
      _loadEvents();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transit Calendar'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FavoritesScreen(
                  eventService: _eventService,
                  onEventTap: _navigateToEventDetail,
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SettingsScreen(
                  onThemeChanged: widget.onThemeChanged,
                  onDarkModeToggle: widget.onDarkModeToggle,
                  isDarkMode: widget.isDarkMode,
                  currentTheme: widget.currentTheme,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(12),
            child: TableCalendar(
              firstDay: DateTime(2023),
              lastDay: DateTime(2030),
              focusedDay: _focusedDate,
              selectedDayPredicate: (day) => isSameDay(_selectedDate, day),
              onDaySelected: _onDaySelected,
              onPageChanged: (focusedDay) {
                _focusedDate = focusedDay;
              },
              eventLoader: (day) {
                return _allEvents
                    .where((event) =>
                        event.startTime.year == day.year &&
                        event.startTime.month == day.month &&
                        event.startTime.day == day.day)
                    .length;
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Text(
                  'Events for ${DateFormat('MMM d, y').format(_selectedDate)}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Spacer(),
                if (_selectedDateEvents.isNotEmpty)
                  Badge(
                    label: Text(_selectedDateEvents.length.toString()),
                    child: const SizedBox(width: 20, height: 20),
                  ),
              ],
            ),
          ),
          Expanded(
            child: _selectedDateEvents.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.event_note,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No events scheduled',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: Colors.grey[600],
                              ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _selectedDateEvents.length,
                    itemBuilder: (context, index) {
                      final event = _selectedDateEvents[index];
                      return _EventCard(
                        event: event,
                        onTap: () => _navigateToEventDetail(event),
                        onFavoriteTap: () async {
                          await _eventService.toggleFavorite(event.id);
                          _loadEvents();
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddEvent,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  final TransitEvent event;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;

  const _EventCard({
    Key? key,
    required this.event,
    required this.onTap,
    required this.onFavoriteTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: Text(
          event.typeEmoji,
          style: const TextStyle(fontSize: 32),
        ),
        title: Text(event.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              '${event.from} → ${event.to}',
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 2),
            Text(
              '${DateFormat('HH:mm').format(event.startTime)} - ${DateFormat('HH:mm').format(event.endTime)} (${event.durationString})',
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
        trailing: IconButton(
          icon: Icon(
            event.isFavorite ? Icons.favorite : Icons.favorite_border,
            color: event.isFavorite ? Colors.red : null,
          ),
          onPressed: onFavoriteTap,
        ),
        onTap: onTap,
      ),
    );
  }
}
