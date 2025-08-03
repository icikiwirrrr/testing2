import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 100.w, // Kurangi dari 120.w ke 100.w
              height: 100.w, // Kurangi dari 120.w ke 100.w
              decoration: BoxDecoration(
                color: Colors.grey[400],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.person,
                size: 50.sp, // Kurangi dari 60.sp ke 50.sp
                color: Colors.white,
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 32.w, // Kurangi dari 36.w ke 32.w
                height: 32.w, // Kurangi dari 36.w ke 32.w
                decoration: const BoxDecoration(
                  color: Color(0xFF2E7D32),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.edit,
                  color: Colors.white,
                  size: 18.sp, // Kurangi dari 20.sp ke 18.sp
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h), // Kurangi dari 20.h ke 12.h
        Text(
          'Fairuz Zaki',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 20.sp, // Kurangi dari 24.sp ke 20.sp
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 4.h), // Kurangi dari 8.h ke 4.h
        Text(
          'fairuzzaki972@gmail.com',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 14.sp, // Kurangi dari 16.sp ke 14.sp
            fontWeight: FontWeight.w400,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}