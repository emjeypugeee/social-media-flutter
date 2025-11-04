import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  final String username;
  const ProfileAvatar({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: Colors.pinkAccent,
          child: const Icon(Icons.person, size: 30, color: Colors.white),
        ),
        const SizedBox(height: 5),
        Text(username),
      ],
    );
  }
}
