// door_controller_proxy.dart
import 'dart:async';
import 'dart:isolate';
import 'door_controller_isolate.dart';
import 'door_state.dart';

class DoorControllerProxy {
  late SendPort _isolatePort;
  late ReceivePort _receivePort;
  Isolate? _isolate;

  SMDoorState _doorState = SMDoorState.unknown;
  String? _smState;

  //final void Function(String event, [Object? data])? onPost2Hub;
  final void Function(String event, Object? data)? onPost2Hub;
  final void Function(SMDoorState state)? onStateChanged;

  DoorControllerProxy({
    this.onPost2Hub,
    this.onStateChanged,
  });

  Future<void> start() async {
    _receivePort = ReceivePort();
    _isolate = await Isolate.spawn(
      doorControllerIsolateEntry,
      _receivePort.sendPort,
    );

    final completer = Completer<SendPort>();
    _receivePort.listen((message) {

      print('_receivePort->$message');

      if (message is SendPort) {
        completer.complete(message);
        return;
      }
      if (message is Map) {
        _handleMessage(message);
      }
    });
    _isolatePort = await completer.future;
  }

  void _handleMessage(Map message) {
    print ('DoorControllerProxy._handleMessage->$message');
    switch (message['type']) {
      case 'stateChanged':
        _doorState = SMDoorState.values[message['state'] as int];
        onStateChanged?.call(_doorState);
        break;
      case 'post2Hub':
        onPost2Hub?.call(message['event'] as String, message['data']);
        break;
      case 'doorState':
        _doorState = SMDoorState.values[message['state'] as int];
        break;
      case 'smState':
        _smState = message['state'] as String?;
        break;
    }
  }

  void init() => _isolatePort.send({'cmd': 'init'});
  void post(String event) => _isolatePort.send({'cmd': 'post', 'event': event});

  Future<SMDoorState> getDoorState() async {
    final port = ReceivePort();
    _isolatePort.send({'cmd': 'getDoorState'});
    // можно сделать через Completer, если нужно именно Future
    return _doorState; // или дождаться ответа
  }

  void dispose() {
    _isolatePort.send({'cmd': 'dispose'});
    _isolate?.kill(priority: Isolate.immediate);
    _receivePort.close();
  }
}
