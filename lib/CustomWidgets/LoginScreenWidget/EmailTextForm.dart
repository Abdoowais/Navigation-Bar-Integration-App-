import 'package:flutter/material.dart';

class EmailTextForm extends StatefulWidget {
  final IconData? suffixicon;

  const EmailTextForm({
    super.key,
    required this.hinttext,
    required this.prefixicon,
    required this.text,
    this.suffixicon,
  });
  final String hinttext;
  final IconData prefixicon;
  final bool text;

  @override
  State<EmailTextForm> createState() => _EmailTextFormState();
}

class _EmailTextFormState extends State<EmailTextForm> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.text;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: widget.text ? _obscureText : false,
      keyboardType: TextInputType.text,
      style: TextStyle(fontSize: 20),
      decoration: InputDecoration(
        filled: true,
        fillColor: Color(0xffe7edeb),
        hintText: widget.hinttext,
        hintStyle: TextStyle(color: Color(0xffb6bab9)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none, // مفيش حدود
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Color.fromARGB(255, 95, 100, 98)),
        ),
        prefixIcon: Icon(widget.prefixicon),
        suffixIcon: widget.text
            ? IconButton(
                icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
              )
            : null, // لو مش باسورد مش هيظهر
      ),
    );
  }
}
