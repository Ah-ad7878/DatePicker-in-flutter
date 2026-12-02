import 'package:material_ui/material_ui.dart';

class TimePiker extends StatefulWidget {
  const TimePiker({super.key});

  @override
  State<TimePiker> createState() => _TimePikerState();
}

class _TimePikerState extends State<TimePiker> {
  TimeOfDay? selectedTime;

  Future<void> _selectTime() async {
    final TimeOfDay? pickTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickTime != null) {
      setState(() {
        selectedTime = pickTime;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text(
          'TimePicker in Flutter',
          style: TextStyle(color: Colors.black, fontWeight: .bold),
        ),
      ),

      body: Center(
        child: Column(
          mainAxisSize: .min,
          spacing: 20,
          children: [
            Text(
              selectedTime != null
                  ? selectedTime!.format(context)
                  : 'No time found',

              style: TextStyle(
                color: Colors.red,
                fontWeight: .bold,
                fontSize: 20,
              ),
            ),

            OutlinedButton(onPressed: _selectTime, child: Text('select Time')),
          ],
        ),
      ),
    );
  }
}
