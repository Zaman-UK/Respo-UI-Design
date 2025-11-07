import 'package:flutter/material.dart';

import '../utils/colors/colors.dart';


class ElevatedButtonWidget extends StatefulWidget {
  final String? text;
  final Function()? onPressed;

  const ElevatedButtonWidget({
    Key? key,
    this.text,
    this.onPressed,
  }) : super(key: key);

  @override
  State<ElevatedButtonWidget> createState() => _ElevatedButtonWidgetState();
}

class _ElevatedButtonWidgetState extends State<ElevatedButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue.shade800,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      onPressed: widget.onPressed,
      child: Text(
        widget.text!,
        style: const TextStyle(
            fontWeight: FontWeight.w500, color: Colors.white, fontSize: 16),
      ),
    );
  }
}
