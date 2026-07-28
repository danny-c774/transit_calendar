import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transit_event.dart';
import '../services/event_service.dart';

class AddEventScreen extends StatefulWidget {
  final EventService eventService;

  const AddEventScreen({
    Key? key,
    required this.eventService,
  }) : super(key: key);

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  late TextEditingController _nameController;
  late TextEditingController _fromController;
  late TextEditingController _toController;
  late TextEditingController _routeController;
  late TextEditingController _notesController;
  late TextEditingController _stationController;

  TransitType _selectedType = TransitType.train;
  DateTime? _selectedStartTime;
  DateTime? _selectedEndTime;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _fromController = TextEditingController();
    _toController = TextEditingController();
    _routeController = TextEditingController();
    _notesController = TextEditingController();
    _stationController = TextEditingController();
    _selectedStartTime = DateTime.now();
    _selectedEndTime = DateTime.now().add(const Duration(hours: 1));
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

  Future<void> _selectDateTime(bool isStart) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: isStart ? _selectedStartTime ?? DateTime.now() : _selectedEndTime ?? DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );

    if (pickedDate != null) {
      if (!mounted) return;
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(
          isStart ? _selectedStartTime ?? DateTime.now() : _selectedEndTime ?? DateTime.now(),
        ),
      );

      if (pickedTime != null) {
        final DateTime selectedDateTime = DateTime(
          pickedDate.year,
          pickedDate.month,
          pickedDate.day,
          pickedTime.hour,
          pickedTime.minute,
        );

        setState(() {
          if (isStart) {
            _selectedStartTime = selectedDateTime;
          } else {
            _selectedEndTime = selectedDateTime;
          }
        });
      }
    }
  }

  Future<void> _saveEvent() async {
    if (_nameController.text.isEmpty ||
        _fromController.text.isEmpty ||
        _toController.text.isEmpty ||
        _routeController.text.isEmpty ||
        _selectedStartTime == null ||
        _selectedEndTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields')),
      );
      return;
    }

    if (_selectedEndTime!.isBefore(_selectedStartTime!)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('End time must be after start time')),
      );
      return;
    }

    final event = TransitEvent(
      name: _nameController.text,
      type: _selectedType,
      startTime: _selectedStartTime!,
      endTime: _selectedEndTime!,
      from: _fromController.text,
      to: _toController.text,
      routeNumber: _routeController.text,
      notes: _notesController.text.isEmpty ? null : _notesController.text,
      station: _stationController.text.isEmpty ? null : _stationController.text,
    );

    await widget.eventService.addEvent(event);
    if (mounted) {
      Navigator.pop(context, event);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Transit Event'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Transit Type Selection
            Text(
              'Transit Type',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Row(
              children: TransitType.values.map((type) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(
                        type == TransitType.train
                            ? 'Train'
                            : type == TransitType.bus
                                ? 'Bus'
                                : 'Tram',
                      ),
                      selected: _selectedType == type,
                      onSelected: (selected) {
                        setState(() => _selectedType = type);
                      },
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // Event Name
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Event Name',
                hintText: 'e.g., Morning Commute',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // From and To
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _fromController,
                    decoration: InputDecoration(
                      labelText: 'From',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _toController,
                    decoration: InputDecoration(
                      labelText: 'To',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Route Number
            TextField(
              controller: _routeController,
              decoration: InputDecoration(
                labelText: 'Route Number',
                hintText: 'e.g., Route 42',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Station (Optional)
            TextField(
              controller: _stationController,
              decoration: InputDecoration(
                labelText: 'Station (Optional)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Start Time
            Text(
              'Start Time',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () => _selectDateTime(true),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _selectedStartTime != null
                      ? DateFormat('MMM d, HH:mm').format(_selectedStartTime!)
                      : 'Select start time',
                ),
              ),
            ),
            const SizedBox(height: 16),

            // End Time
            Text(
              'End Time',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () => _selectDateTime(false),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _selectedEndTime != null
                      ? DateFormat('MMM d, HH:mm').format(_selectedEndTime!)
                      : 'Select end time',
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Notes
            TextField(
              controller: _notesController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Notes (Optional)',
                hintText: 'Add any additional notes...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveEvent,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text('Save Event'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
