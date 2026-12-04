import 'door_isolate_helper.dart';
import 'state_machines_hub.dart';

enum DoorState { unknown, open, close }

class DoorController {
  final StateMachineHub? _hub;
  final Door_isolateHelper _stateMachine = Door_isolateHelper();
  DoorState _doorState = DoorState.unknown;

  DoorController([this._hub]) {
    _stateMachine.setController(this);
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
    _stateMachine.dispose();
  }
}
