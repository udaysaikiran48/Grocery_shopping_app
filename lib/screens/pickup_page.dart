import 'package:flutter/material.dart';

class PickupPage extends StatefulWidget {
  @override
  _PickupPageState createState() => _PickupPageState();
}

class _PickupPageState extends State<PickupPage> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  void _pickDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 30)),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  void _pickTime() async {
    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      setState(() {
        selectedTime = time;
      });
    }
  }

  void _confirmPickup() {
    if (selectedDate != null && selectedTime != null) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text('Pickup Scheduled'),
          content: Text(
              'Your pickup is scheduled for ${selectedDate!.toLocal().toString().split(' ')[0]} at ${selectedTime!.format(context)}'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('OK'),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please select date and time')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pickup Scheduling')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Select Pickup Date:', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: _pickDate,
              child: Text(selectedDate == null
                  ? 'Pick Date'
                  : '${selectedDate!.toLocal().toString().split(' ')[0]}'),
            ),
            SizedBox(height: 20),
            Text('Select Pickup Time:', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: _pickTime,
              child: Text(selectedTime == null
                  ? 'Pick Time'
                  : '${selectedTime!.format(context)}'),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: _confirmPickup,
              child: Text('Confirm Pickup'),
            ),
          ],
        ),
      ),
    );
  }
}
