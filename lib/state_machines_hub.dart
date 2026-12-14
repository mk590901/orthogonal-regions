import 'dart:async';
import '../core/cross_event_wrapper.dart';
import 'door_controller.dart';
import 'cooking_controller.dart';
import 'door_state.dart';

class StateMachinesHub {

  final DoorController _doorController;
  final CookingController _cookingController;
  late  SMDoorState _doorState = SMDoorState.unknown;

  final _eventController = StreamController<CrossEventWrapper>.broadcast();
  late StreamSubscription _subscription;

  StateMachinesHub (this._doorController, this._cookingController) {
    _doorController.setHub(this);
    _cookingController.setHub(this);
    createHandler();
  }

  DoorController    doorController() => _doorController;
  CookingController cookingController() => _cookingController;

  void createHandler() {
    _subscription = _eventController.stream.listen((eventWrapper) {
      processing(eventWrapper);
    });
  }

  void init() {
    _doorController.init();
    _cookingController.init();
  }

  void post(String event, [Object? data]) {
    _eventController.add(CrossEventWrapper(event, data));
  }

  void processing(CrossEventWrapper eventWrapper) {
    print('StateMachinesHub: [${eventWrapper.event()}->${eventWrapper.data()}]');
    _doorState = eventWrapper.data() as SMDoorState;
    if (_doorState == SMDoorState.open) {
      _cookingController.stop();
    }
  }

  SMDoorState doorState() {
    return _doorState;
  }

  void dispose() {
    print ('------- StateMachinesHub.dispose -------');

    _subscription.cancel();
    _eventController.close();
    _doorController.dispose();
    _cookingController.dispose();

  }

}