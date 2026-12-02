import 'dart:async';
import 'cooking_isolate_helper.dart';

enum DoorState { unknown, open, close }

class CookingController {

  final Cooking_isolateHelper _stateMachine = Cooking_isolateHelper();
  Timer? _heatingTimer;
  late int _heatingTime;

  DoorController() {
    _stateMachine.setController(this);
  }

  void init() {
    _stateMachine.init();
  }

  String? stateMachineState() {
    return _stateMachine.state();
  }

  void setHeatingTime(int time) {
    _heatingTime = time;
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
    _stateMachine?.dispose();
  }

}
