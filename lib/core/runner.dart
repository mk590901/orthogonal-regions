import 'dart:async';
import 'i_q_hsm_state_machine_helper.dart';
import 'threaded_code_executor.dart';
import 'cross_event_wrapper.dart';

//  The method of processing events has been changed Aug 5 2025.
//  The variant with StreamController<TcEventWrapper>.broadcast() has been implemented.
//  Unlike the previous method, which uses the Queue<TcEventWrapper> queue, the new method
//  allows to avoid recursion when processing events.

class Runner {

  final _eventController = StreamController<CrossEventWrapper>.broadcast();
  late StreamSubscription _subscription;
  final IQHsmStateMachineHelper? _helper;
  late String targetState;

  Runner (this._helper) {
    createHandler();
  }

  void createHandler() {
    _subscription = _eventController.stream.listen((eventWrapper) {
      ThreadedCodeExecutor? executor = _helper?.executor(eventWrapper.event());
      executor?.executeSync(eventWrapper.data());
    });
  }

  void dispose() {
    _subscription.cancel();
    _eventController.close();
    print ('------- Runner.dispose -------');
  }

  void post(String event, [Object? data]) {
    _eventController.add(CrossEventWrapper(event, data));
  }


}
