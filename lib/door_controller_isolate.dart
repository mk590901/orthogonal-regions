// door_controller_isolate.dart
import 'dart:isolate';
import 'door_helper.dart';
import 'state_machines_hub.dart';
import 'door_state.dart';

class DoorControllerIsolate {
  late StateMachinesHub? _hub = null;
  final DoorHelper _stateMachine = DoorHelper();
  SMDoorState _doorState = SMDoorState.unknown;
  SendPort? _mainPort;

  DoorControllerIsolate() {
    _stateMachine.setControllerIsolate(this);
  }

  void setMainPort(SendPort port) => _mainPort = port;

  void setHub(StateMachinesHub? hub) => _hub = hub;

  void init() {
    _stateMachine.init();
    _stateMachine.run('CheckState');
  }

  String? stateMachineState() => _stateMachine.state();

  SMDoorState doorState() => _doorState;

  void setDoorState(SMDoorState doorState) {
    _doorState = doorState;
    // Notifying the main isolate of a change in status.
    _mainPort?.send({
      'type': 'stateChanged',
      'state': doorState.index,
    });
  }

  void post(String event) => _stateMachine.run(event);

  void post2Hub(String event, [Object? data]) {
    _mainPort?.send({
      'type': 'post2Hub',
      'event': event,
      'data': data,
    });
  }

  void dispose() => _stateMachine.dispose();
}

// Isolate entry point
void doorControllerIsolateEntry(SendPort mainSendPort) {
  print('doorControllerIsolateEntry');
  final receivePort = ReceivePort();

  mainSendPort.send(receivePort.sendPort); // Giving the port back

  final controller = DoorControllerIsolate();
  controller.setMainPort(mainSendPort);

  receivePort.listen((message) {
    print('doorControllerIsolateEntry->$message');

    if (message is! Map) return;

    final cmd = message['cmd'];
    switch (cmd) {
      case 'init':
        controller.init();
        break;
      case 'post':
        controller.post(message['event'] as String);
        break;
      case 'setHub':
      // The Hub resides on the main isolate, so we don't create it here;
      // instead, we simply store a flag/reference via a port if needed.
        break;
      case 'getDoorState':
        mainSendPort.send({
          'type': 'doorState',
          'state': controller.doorState().index,
        });
        break;
      case 'getStateMachineState':
        mainSendPort.send({
          'type': 'smState',
          'state': controller.stateMachineState(),
        });
        break;
      case 'dispose':
        controller.dispose();
        receivePort.close();
        break;
    }
  });
}
