import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transit_event.dart';
import '../services/event_service.dart';

class EventDetailScreen extends StatefulWidget {
  final TransitEvent event;
  final EventService eventService;

  const EventDetailScreen({
    Key? key,
    required this.event,
    required this.eventService,
  }) : super(key: key);

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  late TransitEvent _event;
  late TextEditingController _nameController;
  late TextEditingController _fromController;
  late TextEditingController _toController;
  late TextEditingController _routeController;
  late TextEditingController _notesController;
  late TextEditingController _stationController;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _event = widget.event;
    _nameController = TextEditingController(text: _event.name);
    _fromController = TextEditingController(text: _event.from);
    _toController = TextEditingController(text: _event.to);
    _routeController = TextEditingController(text: _event.routeNumber);
    _notesController = TextEditingController(text: _event.notes ?? '');
    _stationController = TextEditingController(text: _event.station ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _fromController.dispose();
    _toController.dispose();
    _routeController.dispose();
    _notesController.dispose();
    _stationController.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    final updatedEvent = _event.copyWith(
      name: _nameController.text,
      from: _fromController.text,
      to: _toController.text,
      routeNumber: _routeController.text,
      notes: _notesController.text.isEmpty ? null : _notesController.text,
      station: _stationController.text.isEmpty ? null : _stationController.text,
    );

    await widget.eventService.updateEvent(updatedEvent);
    setState(() {
      _event = updatedEvent;
      _isEditing = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Event updated')),
      );
    }
  }

  Future<void> _deleteEvent() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Event'),
        content: const Text('Are you sure you want to delete this event?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed ?? false) {
      await widget.eventService.deleteEvent(_event.id);
      if (mounted) {
        Navigator.pop(context, true);
      }
    }
  }

  Future<void> _toggleFavorite() async {
    await widget.eventService.toggleFavorite(_event.id);
    setState(() {
      _event = _event.copyWith(isFavorite: !_event.isFavorite);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Details'),
        actions: [
          IconButton(
            icon: Icon(_event.isFavorite ? Icons.favorite : Icons.favorite_border),
            onPressed: _toggleFavorite,
          ),
          if (!_isEditing)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => setState(() => _isEditing = true),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with emoji and type
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Text(
                    _event.typeEmoji,
                    style: const TextStyle(fontSize: 48),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!_isEditing)
                          Text(
                            _event.name,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          )
                        else
                          TextField(
                            controller: _nameController,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                            decoration: const InputDecoration(
                              border: UnderlineInputBorder(),
                            ),
                          ),
                        const SizedBox(height: 8),
                        Text(
                          _event.type == TransitType.train
                              ? 'Train'
                              : _event.type == TransitType.bus
                                  ? 'Bus'
                                  : 'Tram',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.color
                                    ?.withOpacity(0.7),
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Route and Station Info
            _buildInfoSection(
              context,
              'Route Information',
              [
                _buildInfoRow('Route', _routeController, _isEditing),
                _buildInfoRow('Station', _stationController, _isEditing, optional: true),
              ],
            ),
            const SizedBox(height: 24),

            // Journey Info
            _buildInfoSection(
              context,
              'Journey',
              [
                _buildInfoRow('From', _fromController, _isEditing),
                _buildInfoRow('To', _toController, _isEditing),
              ],
            ),
            const SizedBox(height: 24),

            // Time Info
            _buildInfoSection(
              context,
              'Time Schedule',
              [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Start Time',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Colors.grey[600],
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat('MMM d, HH:mm').format(_event.startTime),
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'End Time',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Colors.grey[600],
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat('MMM d, HH:mm').format(_event.endTime),
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Divider(),
                ),
                Row(
                  children: [
                    Text(
                      'Duration',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey[600],
                          ),
                    ),
                    const Spacer(),
                    Text(
                      _event.durationString,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Notes
            if (_event.notes != null && _event.notes!.isNotEmpty || _isEditing)
              _buildInfoSection(
                context,
                'Notes',
                [
                  if (!_isEditing)
                    Text(
                      _event.notes ?? '',
                      style: Theme.of(context).textTheme.bodyMedium,
                    )
                  else
                    TextField(
                      controller: _notesController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Add notes...',
                      ),
                    ),
                ],
              ),
            const SizedBox(height: 32),

            // Action Buttons
            if (_isEditing)
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _saveChanges,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Text('Save Changes'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => setState(() => _isEditing = false),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Text('Cancel'),
                      ),
                    ),
                  ),
                ],
              )
            else
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _deleteEvent,
                  icon: const Icon(Icons.delete),
                  label: const Text('Delete Event'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection(
    BuildContext context,
    String title,
    List<Widget> children,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(
    String label,
    TextEditingController controller,
    bool isEditing, {
    bool optional = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
          ),
          Expanded(
            flex: 2,
            child: isEditing
                ? TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      border: const UnderlineInputBorder(),
                      hintText: optional ? '(Optional)' : label,
                    ),
                  )
                : Text(
                    controller.text,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
          ),
        ],
      ),
    );
  }
}
