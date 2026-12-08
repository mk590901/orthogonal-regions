import 'door_helper.dart';
import 'state_machines_hub.dart';
import 'door_state.dart';

//enum DoorState { unknown, open, close, undefine }

class DoorController {
  late StateMachinesHub? _hub = null;
  final DoorHelper _stateMachine = DoorHelper();
  DoorState _doorState = DoorState.unknown;

  DoorController() {
    _stateMachine.setController(this);
  }

  void setHub(StateMachinesHub? hub) {
    _hub = hub;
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

  void post2Hub(String event, [Object? data]) {
    _hub?.post(event, data);
  }

  void dispose() {
    _stateMachine.dispose();
  }
}
