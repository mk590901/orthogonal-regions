// door_controller_isolate.dart
import 'dart:isolate';
import 'door_helper.dart';
import 'state_machines_hub.dart';
import 'door_state.dart';

//enum DoorState { unknown, open, close, undefine }

class DoorControllerIsolate {
  late StateMachinesHub? _hub = null;
  final DoorHelper _stateMachine = DoorHelper();
  DoorState _doorState = DoorState.unknown;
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

  DoorState doorState() => _doorState;

  void setDoorState(DoorState doorState) {
    _doorState = doorState;
    // уведомляем главный изолят об изменении состояния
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

// Точка входа isolate
void doorControllerIsolateEntry(SendPort mainSendPort) {
  final receivePort = ReceivePort();
  mainSendPort.send(receivePort.sendPort); // отдаём порт обратно

  final controller = DoorControllerIsolate();
  controller.setMainPort(mainSendPort);

  receivePort.listen((message) {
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
      // Hub живёт на главном изоляте, поэтому здесь его не создаём,
      // а просто сохраняем флаг/ссылку через порт при необходимости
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
