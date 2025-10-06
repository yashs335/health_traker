import 'package:flutter/material.dart';
import 'package:flutter_animated_icons/icons8.dart';
import 'package:health_traker/resources/res_colors.dart';
import 'package:health_traker/screens/step_counter/bloc/step_counter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:permission_handler/permission_handler.dart';

class StepCounter extends StatefulWidget {
  const StepCounter({super.key});

  @override
  _StepCounterState createState() => _StepCounterState();
}

class _StepCounterState extends State<StepCounter> {
  final StepCounterBloc _bloc = StepCounterBloc();

  @override
  void initState() {
    super.initState();
    initPlatformState();
  }

  Future<bool> _checkActivityRecognitionPermission() async {
    bool granted = await Permission.activityRecognition.isGranted;

    if (!granted) {
      granted =
          await Permission.activityRecognition.request() ==
          PermissionStatus.granted;
    }
    return granted;
  }

  Future<void> initPlatformState() async {
    bool granted = await _checkActivityRecognitionPermission();
    if (!granted) {}
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.5,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              'Pedometer',
              style: TextStyle(
                color: ResColors.textColor,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            ColorFiltered(
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
              child: StreamBuilder<bool>(
                stream: _bloc.isWalking,
                builder: (context, asyncSnapshot) {
                  return Lottie.asset(
                    Icons8.walk,
                    animate: _bloc.isWalking.value,
                    filterQuality: FilterQuality.high,
                  );
                },
              ),
            ),
            Text(
              'Steps Taken',
              style: TextStyle(
                color: ResColors.textColor,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            StreamBuilder<int>(
              stream: _bloc.steps,
              builder: (context, asyncSnapshot) {
                return Text(
                  asyncSnapshot.data.toString(),
                  style: TextStyle(fontSize: 60, color: Colors.white),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
