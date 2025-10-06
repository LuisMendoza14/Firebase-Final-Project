import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // For FilteringTextInputFormatter

class NumberInputModal extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();

  NumberInputModal({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Enter a Number'),
      content: TextField(
        controller: _controller,
        keyboardType: TextInputType.number,
        inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.digitsOnly,
        ],
        decoration: const InputDecoration(hintText: 'Enter a number here'),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(null); // Return null on cancel
          },
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            final String text = _controller.text;
            final int? number = int.tryParse(text);
            Navigator.of(
              context,
            ).pop(number); // Return the parsed number (or null if invalid)
          },
          child: const Text('OK'),
        ),
      ],
    );
  }
}
