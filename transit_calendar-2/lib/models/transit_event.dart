import 'package:uuid/uuid.dart';

enum TransitType { train, bus, tram }

class TransitEvent {
  final String id;
  final String name;
  final TransitType type;
  final DateTime startTime;
  final DateTime endTime;
  final String from;
  final String to;
  final String routeNumber;
  final bool isFavorite;
  final String? notes;
  final String? station;

  TransitEvent({
    String? id,
    required this.name,
    required this.type,
    required this.startTime,
    required this.endTime,
    required this.from,
    required this.to,
    required this.routeNumber,
    this.isFavorite = false,
    this.notes,
    this.station,
  }) : id = id ?? const Uuid().v4();

  TransitEvent copyWith({
    String? id,
    String? name,
    TransitType? type,
    DateTime? startTime,
    DateTime? endTime,
    String? from,
    String? to,
    String? routeNumber,
    bool? isFavorite,
    String? notes,
    String? station,
  }) {
    return TransitEvent(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      from: from ?? this.from,
      to: to ?? this.to,
      routeNumber: routeNumber ?? this.routeNumber,
      isFavorite: isFavorite ?? this.isFavorite,
      notes: notes ?? this.notes,
      station: station ?? this.station,
    );
  }

  String get typeEmoji {
    switch (type) {
      case TransitType.train:
        return '🚆';
      case TransitType.bus:
        return '🚌';
      case TransitType.tram:
        return '🚊';
    }
  }

  String get durationString {
    final duration = endTime.difference(startTime);
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    if (hours == 0) {
      return '${minutes}m';
    }
    return '${hours}h ${minutes}m';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type.toString(),
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'from': from,
      'to': to,
      'routeNumber': routeNumber,
      'isFavorite': isFavorite,
      'notes': notes,
      'station': station,
    };
  }

  factory TransitEvent.fromJson(Map<String, dynamic> json) {
    return TransitEvent(
      id: json['id'],
      name: json['name'],
      type: TransitType.values
          .firstWhere((e) => e.toString() == json['type']),
      startTime: DateTime.parse(json['startTime']),
      endTime: DateTime.parse(json['endTime']),
      from: json['from'],
      to: json['to'],
      routeNumber: json['routeNumber'],
      isFavorite: json['isFavorite'] ?? false,
      notes: json['notes'],
      station: json['station'],
    );
  }
}
