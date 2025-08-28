import 'package:flutter/material.dart';

class MonthYearPickerDialog extends StatefulWidget {
  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;

  const MonthYearPickerDialog({
    Key? key,
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
  }) : super(key: key);

  @override
  _MonthYearPickerDialogState createState() => _MonthYearPickerDialogState();
}

class _MonthYearPickerDialogState extends State<MonthYearPickerDialog> {
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Select Month & Year'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Month Picker
            DropdownButton<int>(
              value: _selectedDate.month,
              onChanged: (int? newMonth) {
                setState(() {
                  _selectedDate = DateTime(_selectedDate.year, newMonth!);
                });
              },
              items: List.generate(13, (index) {
                return DropdownMenuItem(
                  value: index ,
                  child: Text(monthName(index)),
                );
              }),
            ),
            // Year Picker
            DropdownButton<int>(
              value: _selectedDate.year,
              onChanged: (int? newYear) {
                setState(() {
                  _selectedDate = DateTime(newYear!, _selectedDate.month);
                });
              },
              items: List.generate(
                widget.lastDate.year - widget.firstDate.year + 1,
                    (index) {
                  final year = widget.firstDate.year + index;
                  return DropdownMenuItem(
                    value: year,
                    child: Text(year.toString()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(null); // User canceled
          },
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(_selectedDate); // Return selected date
          },
          child: const Text('OK'),
        ),
      ],
    );
  }

  String monthName(int month) {
    switch (month) {
      case 1:
        return "January";
      case 2:
        return "February";
      case 3:
        return "March";
      case 4:
        return "April";
      case 5:
        return "May";
      case 6:
        return "June";
      case 7:
        return "July";
      case 8:
        return "August";
      case 9:
        return "September";
      case 10:
        return "October";
      case 11:
        return "November";
      case 12:
        return "December";
      default:
        return "";
    }
  }
}

class YearPickerDialog extends StatelessWidget {
  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;

  YearPickerDialog({
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Select Year'),
      content: Container(
        height: 200,  // Adjust the height as needed
        width: 300,   // Adjust the width as needed
        child: YearPicker(
          selectedDate: initialDate,
          firstDate: firstDate,
          lastDate: lastDate,
          onChanged: (DateTime dateTime) {
            Navigator.of(context).pop(dateTime);  // Close the dialog and return selected year
          },
        ),
      ),
    );
  }
}
