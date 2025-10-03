import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:health/health.dart';
import 'package:permission_handler/permission_handler.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Permission.activityRecognition.request();
  await Permission.location.request();
  await Health().configure();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  final Health health = Health();
  bool _isLoading = false;
  String? _step;
  String? _heartRate;

  final Stream _stopwatchStream = Stream.periodic(Duration(minutes: 1));

  @override
  void initState() {
    super.initState();
    authorize();
    _stopwatchStream.listen((event) {
      authorize();
    });
  }

  void authorize() async {
    var types = [HealthDataType.STEPS, HealthDataType.HEART_RATE];
    setState(() {
      _isLoading = true;
    });
    bool requested = await health.requestAuthorization(types);
    DateTime now = DateTime.now();

    var permission = [HealthDataAccess.READ_WRITE, HealthDataAccess.READ_WRITE];

    await health.requestAuthorization(types, permissions: permission);

    List<HealthDataPoint> healthData = await health.getHealthDataFromTypes(
      types: types,
      startTime: now.subtract(Duration(days: 1)),
      endTime: now,
    );

    print(" Health data: $healthData");
    if (healthData.isNotEmpty) {
      _step = healthData[0].value.toString();
      _heartRate = healthData[1].value.toString();
    }

    // bool success = await health.writeHealthData(
    //   value: 10,
    //   type: HealthDataType.STEPS,
    //   startTime: now.subtract(Duration(days: 1)),
    //   endTime: now,
    //   unit: HealthDataUnit.COUNT,
    // );
    // if (success) {
    // List<HealthDataPoint> healthData = await health.getHealthDataFromTypes(
    //   types: types,
    //   startTime: now.subtract(Duration(days: 1)),
    //   endTime: now.add(Duration(days: 1)),
    // );
    final step = await health.getTotalStepsInInterval(
      now.subtract(Duration(days: 1)),
      now,
    );
    if (step != null) {
      setState(() {
        _step = step.toString();
      });
      print(" Total steps: $step");
    }
    print(" Health data: $healthData");
    // if(_step.)
    // _step = healthData[0].value;
    _heartRate = healthData[1].value.toString();
    // }

    // if (kDebugMode) {
    //   print("Write was ${success ? "successful" : "unsuccessful"}");
    // }
    setState(() {
      _isLoading = false;
    });
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            SizedBox(height: 50),
            _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: authorize,
                    child: const Text('Authorize'),
                  ),
            SizedBox(height: 20),
            Text("Steps: ${_step ?? 'Not fetched'}"),
            SizedBox(height: 20),
            Text("Heart Rate: ${_heartRate ?? 'Not fetched'}"),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
