import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/transit_event.dart';

class EventService {
  static const String _eventsKey = 'transit_events';
  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> addEvent(TransitEvent event) async {
    final events = await getEvents();
    events.add(event);
    await _saveEvents(events);
  }

  Future<void> updateEvent(TransitEvent event) async {
    final events = await getEvents();
    final index = events.indexWhere((e) => e.id == event.id);
    if (index != -1) {
      events[index] = event;
      await _saveEvents(events);
    }
  }

  Future<void> deleteEvent(String eventId) async {
    final events = await getEvents();
    events.removeWhere((e) => e.id == eventId);
    await _saveEvents(events);
  }

  Future<List<TransitEvent>> getEvents() async {
    final jsonString = _prefs.getString(_eventsKey);
    if (jsonString == null) return [];
    
    final jsonList = jsonDecode(jsonString) as List;
    return jsonList
        .map((item) => TransitEvent.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<TransitEvent>> getEventsForDate(DateTime date) async {
    final events = await getEvents();
    return events
        .where((event) =>
            event.startTime.year == date.year &&
            event.startTime.month == date.month &&
            event.startTime.day == date.day)
        .toList();
  }

  Future<List<TransitEvent>> getUpcomingEvents({int daysAhead = 7}) async {
    final events = await getEvents();
    final now = DateTime.now();
    final futureDate = now.add(Duration(days: daysAhead));
    
    return events
        .where((event) => 
            event.startTime.isAfter(now) && 
            event.startTime.isBefore(futureDate))
        .toList()
        ..sort((a, b) => a.startTime.compareTo(b.startTime));
  }

  Future<List<TransitEvent>> getFavorites() async {
    final events = await getEvents();
    return events.where((e) => e.isFavorite).toList();
  }

  Future<void> toggleFavorite(String eventId) async {
    final events = await getEvents();
    final index = events.indexWhere((e) => e.id == eventId);
    if (index != -1) {
      events[index] = events[index].copyWith(isFavorite: !events[index].isFavorite);
      await _saveEvents(events);
    }
  }

  Future<void> _saveEvents(List<TransitEvent> events) async {
    final jsonList = events.map((e) => jsonEncode(e.toJson())).toList();
    await _prefs.setString(_eventsKey, jsonEncode(jsonList));
  }

  Future<void> clearAllEvents() async {
    await _prefs.remove(_eventsKey);
  }
}
