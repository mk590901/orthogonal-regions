import 'dart:async';
import '../core/cross_event_wrapper.dart';
import 'door_controller.dart';
import 'cooking_controller.dart';

class StateMachineHub {

  final DoorController _doorController;
  final CookingController _cookingController;

  final _eventController = StreamController<CrossEventWrapper>.broadcast();
  late StreamSubscription _subscription;

  StateMachineHub (this._doorController, this._cookingController) {
    createHandler();
  }

  void createHandler() {
    _subscription = _eventController.stream.listen((eventWrapper) {
      processing(eventWrapper);
    });
  }

  void processing(CrossEventWrapper eventWrapper) {

  }

}