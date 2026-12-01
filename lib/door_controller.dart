import 'door_isolate_helper.dart';

enum DoorState { unknown, open, close }

class DoorController {

  final Door_isolateHelper _stateMachine = Door_isolateHelper();
  DoorState _doorState = DoorState.unknown;

  DoorController() {
    _stateMachine.setController(this);
    // _stateMachine.init();
    // _stateMachine.run('CheckState');
  }

  void init() {
    _stateMachine.init();
    _stateMachine.run('CheckState');
  }

  String? stateMachineState() {
    return _stateMachine.state();
  }

  DoorState doorState() {
    return _doorState;
  }

  void setDoorState(DoorState doorState) {
    _doorState = doorState;
  }

  void post(String event) {
    _stateMachine.run(event);
  }

  void dispose() {
    _stateMachine?.dispose();
  }


}