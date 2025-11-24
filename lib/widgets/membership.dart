import 'package:flutter/material.dart';
import 'package:login_page/constants.dart';

class Membership extends StatelessWidget {
  final Function(String)? onChanged;

  const Membership({Key? key, this.onChanged}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const SizedBox(
          width: kMembershipLabelWidth,
          child: Text("Membership", textAlign: TextAlign.left),
        ),
        const SizedBox(width: kLabelSpacing),
        Expanded(
          child: Row(
            children: [
              _buildMembershipOption("Classic"),
              const SizedBox(width: kSpacingSmall),
              _buildMembershipOption("Silver"),
              const SizedBox(width: kSpacingSmall),
              _buildMembershipOption("Gold"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMembershipOption(String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          backgroundColor: kBackgroundColor,
          child: const Icon(Icons.account_balance_wallet),
        ),
        const SizedBox(width: kSpacingSmall),
        Text(label),
      ],
    );
  }
}
