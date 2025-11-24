import 'package:flutter/material.dart';
import 'package:login_page/constants.dart';

class Gender extends StatelessWidget {
  final Function(String)? onChanged;

  const Gender({Key? key, this.onChanged}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const SizedBox(
          width: kLabelWidth,
          child: Text("Gender", textAlign: TextAlign.left),
        ),
        const SizedBox(width: kLabelSpacing),
        Expanded(
          child: Row(
            children: [
              _buildGenderOption(Icons.face, "Male"),
              const SizedBox(width: 30.0),
              _buildGenderOption(Icons.face, "Female"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGenderOption(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          backgroundColor: kBackgroundColor,
          child: Icon(icon, color: Colors.grey),
        ),
        const SizedBox(width: kSpacingSmall),
        Text(label),
      ],
    );
  }
}
