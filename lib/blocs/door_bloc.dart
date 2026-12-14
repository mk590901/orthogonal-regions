import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../gui_adapter/service_adapter.dart';
import '../door_controller.dart';
import '../door_state.dart';

enum DoorStatus { unknown, closed, opened }

abstract class DoorEvent extends Equatable {
  const DoorEvent();

  @override
  List<Object> get props => [];
}

class SetDoorStatus extends DoorEvent {
  final DoorStatus status;

  const SetDoorStatus(this.status);

  @override
  List<Object> get props => [status];
}

class OpenDoor extends DoorEvent {}

class CloseDoor extends DoorEvent {}

class DoorState extends Equatable {
  final DoorStatus status;

  const DoorState({this.status = DoorStatus.unknown});

  DoorState copyWith({DoorStatus? status}) {
    return DoorState(status: status ?? this.status);
  }

  @override
  List<Object> get props => [status];
}

class DoorBloc extends Bloc<DoorEvent, DoorState> {
  DoorBloc() : super(const DoorState()) {
    ServiceAdapter.instance()?.setDoorBloc(this);
    on<SetDoorStatus>(_onSetStatus);
    on<OpenDoor>(_onOpen);
    on<CloseDoor>(_onClose);
  }

  void _onSetStatus(SetDoorStatus event, Emitter<DoorState> emit) async {
    if (state.status == event.status) {
      return;
    }
    emit(state.copyWith(status: event.status));
    ServiceAdapter.instance()?.hub().doorController().setDoorState(smState(state.status));
    ServiceAdapter.instance()?.hub().doorController().post('Reset');
    ServiceAdapter.instance()?.hub().doorController().post('CheckState');
    await Future.delayed(Duration.zero);
    print ('cookingController->[${ServiceAdapter.instance()?.hub().cookingController().stateMachineState()}]');
    print ('doorController->[${ServiceAdapter.instance()?.hub().doorController().stateMachineState()}]');
 }

  void _onOpen(OpenDoor event, Emitter<DoorState> emit) {
    print ('_onOpen [${ServiceAdapter.instance()?.hub().doorController().doorState()}]');
    if (ServiceAdapter.instance()?.hub().doorController().doorState() == SMDoorState.close) {
      emit(state.copyWith(status: DoorStatus.opened));
      ServiceAdapter.instance()?.hub().doorController().post('Open');
      ServiceAdapter.instance()?.hub().doorController().post2Hub('state', SMDoorState.open);
    }
  }

  void _onClose(CloseDoor event, Emitter<DoorState> emit) {
    print ('_onClose [${ServiceAdapter.instance()?.hub().doorController().doorState()}]');
    if (ServiceAdapter.instance()?.hub().doorController().doorState() == SMDoorState.open) {
      emit(state.copyWith(status: DoorStatus.closed));
      ServiceAdapter.instance()?.hub().doorController().post('Close');
      ServiceAdapter.instance()?.hub().doorController().post2Hub('state', SMDoorState.close);
    }
  }

  void test () async {
    DoorController doorController = DoorController();
    doorController.init();
    await Future.delayed(Duration.zero);
    print ('doorController->[${doorController.stateMachineState()}]');
  }

 SMDoorState smState(DoorStatus status) {
   SMDoorState result = SMDoorState.unknown;
   switch (status) {
     case DoorStatus.unknown:
       result = SMDoorState.unknown;
       break;
     case DoorStatus.closed:
       result = SMDoorState.close;
       break;
     case DoorStatus.opened:
       result = SMDoorState.open;
       break;
   }
   return result;
 }
}
