import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: Center(
        child: Text('Profile', style: AppStyles.headLineStyle1),
      ),
    );
  }
}