import 'package:rxdart/subjects.dart';
import 'package:health/health.dart';

class HeartRateBloc {
  final Health _health = Health();

  // BehaviorSubject to store heart rate
  final BehaviorSubject<int> _heartRate = BehaviorSubject.seeded(0);
  BehaviorSubject<int> get heartRate => _heartRate;

  final BehaviorSubject<bool> _isLoading = BehaviorSubject.seeded(false);
  BehaviorSubject<bool> get isLoading => _isLoading;

  // Fetch heart rate data from Health Connect
  Future<void> fetchHeartRate() async {
    try {
      _isLoading.add(true);
      final types = [HealthDataType.HEART_RATE];
      final permissions = [HealthDataAccess.READ];

      bool authorized = await _health.requestAuthorization(
        types,
        permissions: permissions,
      );

      if (!authorized) {
        _heartRate.add(0);
        print("Health Connect authorization denied");
        _isLoading.add(false);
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
        _isLoading.add(false);
      } else {
        _heartRate.add(0);
        _isLoading.add(false);
      }
      _isLoading.add(false);
    } catch (e) {
      print("Error fetching heart rate: $e");
      _heartRate.add(0);
    } finally {
      _isLoading.add(false);
    }
  }

  void dispose() {
    _heartRate.close();
  }
}
