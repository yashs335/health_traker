import 'package:flutter/material.dart';
import 'package:health_traker/resources/res_colors.dart';
import 'package:health_traker/screens/heart_rate/bloc/heart_rate_bloc.dart';
import 'package:permission_handler/permission_handler.dart';

class HeartRate extends StatefulWidget {
  const HeartRate({super.key});

  @override
  _HeartRateState createState() => _HeartRateState();
}

class _HeartRateState extends State<HeartRate> {
  final HeartRateBloc _bloc = HeartRateBloc();

  @override
  void initState() {
    super.initState();
    _initPermissionsAndFetch();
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

  Future<void> _initPermissionsAndFetch() async {
    bool granted = await _checkActivityRecognitionPermission();

    if (!granted) {
      print("Activity recognition permission denied");
    }
    await _bloc.fetchHeartRate();
  }

  @override
  void dispose() {
    _bloc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.5,
      child: StreamBuilder(
        stream: _bloc.isLoading,
        builder: (context, isLoadingSnapshot) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const SizedBox(height: 30),
                // Heart Rate
                const Text(
                  'Heart Rate',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                isLoadingSnapshot.data ?? false
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: ResColors.textColor,
                          strokeWidth: 2,
                        ),
                      )
                    : StreamBuilder<int>(
                        stream: _bloc.heartRate,
                        builder: (context, snapshot) {
                          int hr = snapshot.data ?? 0;
                          return Text(
                            hr > 0 ? '$hr bpm' : '0 bpm',
                            style: const TextStyle(
                              fontSize: 40,
                              color: ResColors.textColor,
                            ),
                          );
                        },
                      ),
                const SizedBox(height: 30),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40),
                  child: InkWell(
                    onTap: () => _bloc.fetchHeartRate(),
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.09,
                      decoration: BoxDecoration(
                        color: ResColors.backgroundColor,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            spreadRadius: 5,
                            blurRadius: 7,
                            offset: Offset(0, 3), // changes position of shadow
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          'Check Heart Rate',
                          style: TextStyle(
                            fontSize: 30,
                            color: ResColors.textColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
