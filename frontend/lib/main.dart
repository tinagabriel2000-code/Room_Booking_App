import 'package:flutter/material.dart';

import 'constants/app_theme.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const RoomBookingApp());
}

class RoomBookingApp extends StatelessWidget {
  const RoomBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Room Booking',

      theme: AppTheme.lightTheme,

      home: const  HomeScreen(),
    );
  }
}