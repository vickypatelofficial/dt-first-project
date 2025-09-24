import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String hint;
  final String? title;
  final Widget? suffixWidget;
  final bool? hide;
  
  const CustomTextField(
      {super.key,
      required this.hint,
      this.title,
      this.suffixWidget,
      this.hide});

  @override
  Widget build(context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        //1st
        if (title != null)
          Padding(
            padding: EdgeInsets.only(left: 5),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                title ?? '',
                style: const TextStyle(
                    color: Color(0xff695C5C),
                    fontSize: 14,
                    fontWeight: FontWeight.w100),
              ),
            ),
          ),
        if (title != null)
          const SizedBox(
            height: 2,
          ),
        //2nd
        Padding(
          padding: const EdgeInsets.all(10),
          child: TextFormField(
              obscureText: hide ?? false,
              decoration: InputDecoration(
                suffixIcon: suffixWidget,
                // suffixIcon: Text('hi vicky'),
                hintStyle: TextStyle(),
                hintText: hint,
                border: const UnderlineInputBorder(),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.green, width: 2.0),
                ),
                enabledBorder:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.black)),
              )),
        )
      ],
    );
  }
}
