import '../blocs/door_bloc.dart';
import '../blocs/cooking_bloc.dart';

class ServiceAdapter {
  static ServiceAdapter? _instance;

  late DoorBloc? _doorBloc;
  late CookingBloc? _cookingBloc;
  bool textProcessing = false;

  static void initInstance() {
    _instance ??= ServiceAdapter();
    print ('ServiceAdapter.initInstance -- Ok');
  }

  ServiceAdapter() {
    print ("ServiceAdapter() instance was created");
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


}
