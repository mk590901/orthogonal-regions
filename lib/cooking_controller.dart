import 'dart:async';
import 'cooking_isolate_helper.dart';

enum DoorState { unknown, open, close }

class CookingController {

  final Cooking_isolateHelper _stateMachine = Cooking_isolateHelper();
  Timer? _heatingTimer;
  late int _heatingTime;    //  Seconds
  late int _remainingTime;  //  Seconds

  CookingController() {
    _stateMachine.setController(this);
  }

  void setHeatingTime(int time) {
    _heatingTime = time;
  }

  int heatingTime() {
    return _heatingTime;
  }

  void init() {
    _stateMachine.init();
  }

  String? stateMachineState() {
    return _stateMachine.state();
  }

  void post(String event) {
    _stateMachine.run(event);
  }

  void startHeating() {
    _heatingTimer?.cancel();
    _heatingTimer = Timer(Duration(seconds: _heatingTime), () {
      post('Time_Expired');
    });
  }

  void finalHeating() {
    _heatingTimer?.cancel();
  }

  void dispose() {
    _heatingTimer?.cancel();
    _stateMachine.dispose();
  }

  void startCountdown(int seconds) {
    _remainingTime = seconds;

    // Printing the initial value
    print('Left: $_remainingTime s');

    late final Timer timer;
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _remainingTime--;

      if (_remainingTime > 0) {
        print('Left: $_remainingTime s');
      } else {
        print('Timer ended (0 s)');
        timer.cancel(); // Stop timer
      }
    });
  }

}
