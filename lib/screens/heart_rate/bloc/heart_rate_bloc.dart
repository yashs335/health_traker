import 'package:rxdart/subjects.dart';
import 'package:health/health.dart';

class HeartRateBloc {
  final Health _health = Health();

  // BehaviorSubject to store heart rate
  final BehaviorSubject<int> _heartRate = BehaviorSubject.seeded(0);
  BehaviorSubject<int> get heartRate => _heartRate;

  // Fetch heart rate data from Health Connect
  Future<void> fetchHeartRate() async {
    try {
      final types = [HealthDataType.HEART_RATE];
      final permissions = [HealthDataAccess.READ];

      bool authorized = await _health.requestAuthorization(
        types,
        permissions: permissions,
      );

      if (!authorized) {
        _heartRate.add(0);
        print("Health Connect authorization denied");
        return;
      }

      DateTime now = DateTime.now();
      List<HealthDataPoint> heartData = await _health.getHealthDataFromTypes(
        types: types,
        startTime: now.subtract(const Duration(days: 1)),
        endTime: now,
      );

      if (heartData.isNotEmpty) {
        _heartRate.add(int.parse(heartData.last.value?.toString() ?? '0'));
      } else {
        _heartRate.add(0);
      }
    } catch (e) {
      print("Error fetching heart rate: $e");
      _heartRate.add(0);
    }
  }

  void dispose() {
    _heartRate.close();
  }
}
