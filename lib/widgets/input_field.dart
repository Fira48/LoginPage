import 'package:flutter/material.dart';
import 'package:login_page/constants.dart';

class InputField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController? controller;

  const InputField({
    Key? key,
    required this.label,
    required this.hint,
    this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        SizedBox(
          width: kLabelWidth,
          child: Text(label, textAlign: TextAlign.left),
        ),
        const SizedBox(width: kLabelSpacing),
        Expanded(
          child: TextField(
            controller: controller,
            style: const TextStyle(fontSize: kTextSizeSmall),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.all(kPaddingSmall),
              border: OutlineInputBorder(
                borderSide: const BorderSide(color: kBackgroundColor),
                borderRadius: BorderRadius.circular(kBorderRadiusSmall),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: kBackgroundColor),
                borderRadius: BorderRadius.circular(kBorderRadiusSmall),
              ),
              hintText: hint,
              fillColor: kBackgroundColor,
              filled: true,
            ),
          ),
        ),
      ],
    );
  }
}
