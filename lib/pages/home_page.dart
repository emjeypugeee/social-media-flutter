import 'package:flutter/material.dart';
import 'package:social_media/components/custom_bottom_navigator.dart';
import 'package:social_media/components/profile_avatar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.camera_alt_outlined, color: Colors.black),
        title: Image.asset(
          'lib/assets/images/instagram.png',
          height: screenHeight * 0.1,
          width: screenWidth * 0.3,
        ),
        centerTitle: true,
        actions: [
          Icon(Icons.live_tv_outlined, color: Colors.black),
          SizedBox(width: screenWidth * 0.05),
          Icon(Icons.send_outlined, color: Colors.black),
          SizedBox(width: screenWidth * 0.05),
        ],
      ),
      bottomNavigationBar: CustomBottomNavigator(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 10,
                  children: [
                    ProfileAvatar(username: 'Name1'),
                    ProfileAvatar(username: 'Name2'),
                    ProfileAvatar(username: 'Name3'),
                    ProfileAvatar(username: 'Name4'),
                    ProfileAvatar(username: 'Name5'),
                    ProfileAvatar(username: 'Name6'),
                  ],
                ),
              ),
              Divider(color: Colors.grey[300], thickness: 2),
            ],
          ),
        ),
      ),
    );
  }
}
