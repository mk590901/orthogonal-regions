import '../blocs/door_bloc.dart';
import '../blocs/cooking_bloc.dart';
import '../cooking_controller.dart';
import '../door_controller.dart';
import '../state_machines_hub.dart';

class ServiceAdapter {

  final int _heatingTime = 30;

  static ServiceAdapter? _instance;

  late DoorBloc? _doorBloc;
  late CookingBloc? _cookingBloc;
  late StateMachinesHub _hub;

  static void initInstance() {
    _instance ??= ServiceAdapter();
    print ('ServiceAdapter.initInstance -- Ok');
  }

  ServiceAdapter() {
    print ("ServiceAdapter() instance was created");
    //activate();
  }

  void activate() {
    CookingController cookingController = CookingController();
    cookingController.setHeatingTime(_heatingTime);
    DoorController doorController = DoorController();
    _hub = StateMachinesHub(doorController, cookingController);

    Future.delayed(const Duration(seconds: 1));
    print ('cookingController->[${cookingController.stateMachineState()}]');
    print ('doorController->[${doorController.stateMachineState()}]');

    _hub.init();

    Future.delayed(const Duration(seconds: 5));
    print ('cookingController->[${cookingController.stateMachineState()}]');
    print ('doorController->[${doorController.stateMachineState()}]');

  }

  static ServiceAdapter? instance() {
    if (_instance == null) {
      throw Exception("--- ServiceAdapter was not initialized ---");
    }
    return _instance;
  }

  void setDoorBloc(DoorBloc? doorBloc) {
    _doorBloc = doorBloc;
  }

  void setCookingBloc(CookingBloc? cookingBloc) {
    _cookingBloc = cookingBloc;
  }

  int heatingTime() => _heatingTime;

}
