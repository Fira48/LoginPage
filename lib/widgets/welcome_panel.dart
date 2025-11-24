import 'package:flutter/material.dart';

class WelcomePanel extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final VoidCallback? onNext;

  const WelcomePanel({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    this.onNext,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 3.3,
      color: Colors.yellow[600],
      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 70),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: Colors.black87,
            backgroundImage: NetworkImage(imageUrl),
            radius: 70,
          ),
          const SizedBox(height: 60),
          Text(
            title,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 18),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 50),
          if (onNext != null)
            InkWell(
              onTap: onNext,
              child: CircleAvatar(
                backgroundColor: Colors.black87,
                child: Text(
                  ">",
                  style: TextStyle(color: Colors.yellow[600], fontSize: 20),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
