import 'package:material_ui/material_ui.dart';

void main() {
  runApp(DatePicker());
}

class DatePicker extends StatelessWidget {
  const DatePicker({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DatePicker in Flutter',
      debugShowCheckedModeBanner: false,
      home: DatePickerExample(),
    );
  }
}

class DatePickerExample extends StatefulWidget {
  const DatePickerExample({super.key});

  @override
  State<DatePickerExample> createState() => _DatePickerExampleState();
}

class _DatePickerExampleState extends State<DatePickerExample> {
  //after write all main code we create a variable
  DateTime? selectedDate;

  //after this we create a future function
  Future<void> _selectDate() async {
    final DateTime? datepicker = await showDatePicker(
      context: context,
      initialDate: DateTime(
        2026,
        12,
        4,
      ), //this is a initial date which show on datePicker dialog
      firstDate: DateTime(
        2017,
      ), //this is a firstYear like 2017 user cannont backward from 2017
      lastDate: DateTime(2035), //this is a lastYear like 2035 user cannot select forward year from 2035
    );

    //after this we create a setstate
    setState(() {
      selectedDate = datepicker;
    });
  }

  @override
  Widget build(BuildContext context) {
    //we create a ui
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text(
          'DatePicker in flutter',
          style: TextStyle(color: Colors.black, fontWeight: .bold),
        ),
      ),

      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 20,
          children: <Widget>[
            Text(
              selectedDate != null
                  ? '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
                  : 'No date Found here',
            ),

            OutlinedButton(
              onPressed: _selectDate,
              child: Text('Press for selectDate '),
            ),
          ],
        ),
      ),
    );
  }
}
