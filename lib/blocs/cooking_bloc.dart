import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ortogonal_regions/door_state.dart';
import '../gui_adapter/service_adapter.dart';

enum CookingStatus { idle, heatingStart, heating, completed }

abstract class CookingEvent extends Equatable {
  const CookingEvent();

  @override
  List<Object> get props => [];
}

class StartCooking extends CookingEvent {
  final int durationSeconds;

  const StartCooking({this.durationSeconds = 60});

  @override
  List<Object> get props => [durationSeconds];
}

class StopCooking extends CookingEvent {}

class _StartHeating extends CookingEvent {}

class Tick extends CookingEvent {
  final int remaining;

  const Tick(this.remaining);

  @override
  List<Object> get props => [remaining];
}

class CookingState extends Equatable {
  final CookingStatus status;
  final int remainingSeconds;
  final int totalSeconds;
  final double progress;

  const CookingState({
    this.status = CookingStatus.idle,
    this.remainingSeconds = 0,
    this.totalSeconds = 0,
    this.progress = 0.0,
  });

  CookingState copyWith({
    CookingStatus? status,
    int? remainingSeconds,
    int? totalSeconds,
    double? progress,
  }) {
    return CookingState(
      status: status ?? this.status,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      totalSeconds: totalSeconds ?? this.totalSeconds,
      progress: progress ?? this.progress,
    );
  }

  @override
  List<Object> get props => [status, remainingSeconds, totalSeconds, progress];
}

class CookingBloc extends Bloc<CookingEvent, CookingState> {
  Timer? _timer;
  int _total = 0;

  CookingBloc() : super(const CookingState()) {
    ServiceAdapter.instance()?.setCookingBloc(this);
    on<StartCooking>(_onStart);
    on<StopCooking>(_onStop);
    on<_StartHeating>(_onStartHeating);
    on<Tick>(_onTick);
  }

  void _onStart(StartCooking event, Emitter<CookingState> emit) {

    print ('doorState->${ServiceAdapter.instance()?.hub().doorState()}');

    if (!(ServiceAdapter.instance()?.hub().doorState() == SMDoorState.close)) {
      return;
    }

    _timer?.cancel();
    _total = event.durationSeconds;
    emit(state.copyWith(
      status: CookingStatus.heatingStart,
      remainingSeconds: _total,
      totalSeconds: _total,
      progress:  0.0 /*_total.toDouble() - state.remainingSeconds*/,
    ));

    ServiceAdapter.instance()?.hub().cookingController().start();

    // Future.delayed(const Duration(milliseconds: 800), () {
    //   if (!isClosed && state.status == CookingStatus.heatingStart) {
    //     add(_StartHeating());
    //   }
    // });
  }

  void _onStartHeating(_StartHeating event, Emitter<CookingState> emit) {
    emit(state.copyWith(status: CookingStatus.heating));
    _startCountdown();
  }

  void _startCountdown() {
    int remaining = _total;
    if (!isClosed) {
      add(Tick(remaining));
    }
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      remaining--;
      if (!isClosed) {
        add(Tick(remaining));
      } else {
        timer.cancel();
      }
    });
  }

  void _onTick(Tick event, Emitter<CookingState> emit) {
    final remaining = event.remaining;
    final progress = _total > 0 ? 1.0 - (remaining / _total) : 1.0;

    if (remaining <= 0) {
      _timer?.cancel();
      emit(state.copyWith(
        status: CookingStatus.completed,
        remainingSeconds: 0,
        //@progress: 1.0,
      ));
    } else {
      emit(state.copyWith(
        status: CookingStatus.heating,
        remainingSeconds: remaining,
        progress: progress,
      ));
    }
  }

  void _onStop(StopCooking event, Emitter<CookingState> emit) {
    _timer?.cancel();
    emit(const CookingState());
    ServiceAdapter.instance()?.hub().cookingController().stop();
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
