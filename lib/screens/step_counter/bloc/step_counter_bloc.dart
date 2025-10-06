import 'package:pedometer/pedometer.dart';
import 'package:rxdart/subjects.dart';

class StepCounterBloc {
  final Stream<StepCount> _stepCountStream = Pedometer.stepCountStream;
  final Stream<PedestrianStatus> _pedestrianStatusStream =
      Pedometer.pedestrianStatusStream;

  StepCounterBloc() {
    _stepCountStream.listen((event) {
      steps.add(event.steps);
    });

    _pedestrianStatusStream.listen((event) {
      event.status == 'walking' ? isWalking.add(true) : isWalking.add(false);
    });
  }

  final BehaviorSubject<int> _steps = BehaviorSubject.seeded(0);
  BehaviorSubject<int> get steps => _steps;

  final BehaviorSubject<bool> _isWalking = BehaviorSubject.seeded(false);
  BehaviorSubject<bool> get isWalking => _isWalking;

  void upgradeSteps(int steps) {
    upgradeSteps(steps);
  }
}
