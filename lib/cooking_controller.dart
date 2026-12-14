import 'dart:async';
import 'cooking_helper.dart';
import 'state_machines_hub.dart';
import 'door_state.dart';
import 'gui_adapter/service_adapter.dart';

class CookingController {
  late StateMachinesHub? _hub = null;
  final CookingHelper _stateMachine = CookingHelper();
  Timer? _heatingTimer;
  late int _heatingTime;    //  Seconds
  late int _remainingTime;  //  Seconds

  CookingController() {
    _stateMachine.setController(this);
  }

  void setHub(StateMachinesHub? hub) {
    _hub = hub;
  }

  void setHeatingTime(int time) {
    _heatingTime = time;
    _remainingTime = _heatingTime;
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
    print('CookingController.startHeating');
    _heatingTimer?.cancel();
    startCountdown();
  }

  void start() {
    print('CookingController.start');
    _heatingTimer?.cancel();
    _stateMachine.run('Start');
  }

  SMDoorState? doorState() {
    return _hub?.doorState();
  }

  void stop() {
    print('CookingController.stop');
    _heatingTimer?.cancel();
    _stateMachine.run('Stop');
  }

  void finalHeating() {
    _heatingTimer?.cancel();
    print('Cooking.finalHeating');
  }

  void dispose() {
    _heatingTimer?.cancel();
    _stateMachine.dispose();
  }

  void startCountdown() {

    // Printing the initial value
    //print('Left: $_remainingTime s');

    //late final Timer timer;
    _heatingTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      _remainingTime--;

      if (_remainingTime > 0) {
        print('Left: $_remainingTime s');

        ServiceAdapter.instance()?.tick(_remainingTime);

      } else {
        print('Timer ended (0 s)');
        _remainingTime = _heatingTime;
        _heatingTimer?.cancel(); // Stop timer
        _stateMachine.run('Time_Expired');
      }
    });
  }

}
