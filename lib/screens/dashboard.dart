import 'package:flutter/material.dart';
import 'package:health_traker/resources/res_colors.dart';
import 'package:health_traker/screens/heart_rate/heart_rate.dart';
import 'package:health_traker/screens/step_counter/step_counter.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            ResColors.primaryColor,
            ResColors.secondaryColor,
            ResColors.secondaryColor,
            ResColors.primaryColor,
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        // appBar: AppBar(
        //   backgroundColor: Colors.transparent,
        //   title: const Text(
        //     'Health Tracker',
        //     style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        //   ),
        // ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [StepCounter(), HeartRate()],
        ),
      ),
    );
  }
}
