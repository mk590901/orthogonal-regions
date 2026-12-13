//	Class Cooking_isolateHelper automatically generated at 2026-12-01 14:52:29
import '../core/q_hsm_helper.dart';
import '../core/threaded_code_executor.dart';
import 'cooking_controller.dart';
import 'door_controller.dart';
import 'door_state.dart';

class CookingHelper {
	final QHsmHelper	helper_ = QHsmHelper('Cooking');
  late CookingController? cookingController_ = null;

	CookingHelper() {
		createHelper();
	}

  Door_isolateHelper() {
    createHelper();
  }

  void setController(CookingController doorController) {
    cookingController_ = doorController;
  }

  void dispose() {
    helper_.dispose();
  }

  //void cookingEntry([Object? data]) {
	//}

	//void cookingInit([Object? data]) {
	//}

	//void idleEntry([Object? data]) {
	//}

	void idleStart([Object? data]) {

    //print ('------- idleStart -------');

    if (cookingController_ == null) {
      return;
    }

    SMDoorState doorState = cookingController_?.doorState() ?? SMDoorState.undefine;

    //print ('------- idleStart DoorState-> $doorState -------');

    if (doorState == SMDoorState.unknown) {
      helper_.post('Not_Ready');
    }
    else
    if (doorState == SMDoorState.close) {
      helper_.post('Ready_To_Start');
    }
    else
    if (doorState == SMDoorState.open) {
      helper_.post('Not_Ready');
    }

  }

	//void checkDoorEntry([Object? data]) {
	//}

	void idleReset([Object? data]) {
    cookingController_?.finalHeating();
	}

	//void idleExit([Object? data]) {
	//}

	void idleIs_opened([Object? data]) {
	}

	void idleIs_closed([Object? data]) {
	}

	void idleIs_unknown([Object? data]) {
	}

	//void heatingExit([Object? data]) {
	//}

	void heatingIs_opened([Object? data]) {
    cookingController_?.finalHeating();
	}

	void heatingStop([Object? data]) {
	}

	void heatingTime_expired([Object? data]) {
	}

	//void checkDoorExit([Object? data]) {
	//}

	void checkDoorNot_ready([Object? data]) {
	}

	void checkDoorReady_to_start([Object? data]) {
    print ('Start heating');
    cookingController_?.startHeating();
	}

	//void heatingEntry([Object? data]) {
	//}

	void init() {
		helper_.post('init');
	}

	void run(String eventName) {
		helper_.post(eventName);
	}

	String state() {
		return helper_.getState();
	}

	void createHelper() {
		helper_.insert('Cooking', 'init', ThreadedCodeExecutor(helper_, 'Idle', [
			//cookingEntry,
			//cookingInit,
			//idleEntry,
		]));
		helper_.insert('Idle', 'Start', ThreadedCodeExecutor(helper_, 'CheckDoor', [
			idleStart,
			//checkDoorEntry,
		]));
		helper_.insert('Idle', 'Reset', ThreadedCodeExecutor(helper_, 'Idle', [
			idleReset,
			//idleExit,
			//cookingInit,
			//idleEntry,
		]));
		helper_.insert('Idle', 'Is_Opened', ThreadedCodeExecutor(helper_, 'Idle', [
			idleIs_opened,
			//idleExit,
			//idleEntry,
		]));
		helper_.insert('Idle', 'Is_Closed', ThreadedCodeExecutor(helper_, 'Idle', [
			idleIs_closed,
			//idleExit,
			//idleEntry,
		]));
		helper_.insert('Idle', 'Is_Unknown', ThreadedCodeExecutor(helper_, 'Idle', [
			idleIs_unknown,
			//idleExit,
			//idleEntry,
		]));
		helper_.insert('Heating', 'Start', ThreadedCodeExecutor(helper_, 'CheckDoor', [
			idleStart,
			//heatingExit,
			//checkDoorEntry,
		]));
		helper_.insert('Heating', 'Reset', ThreadedCodeExecutor(helper_, 'Idle', [
			idleReset,
			//heatingExit,
			//idleExit,
			//cookingInit,
			//idleEntry,
		]));
		helper_.insert('Heating', 'Is_Opened', ThreadedCodeExecutor(helper_, 'Idle', [
			heatingIs_opened,
			//heatingExit,
			//idleExit,
			//cookingInit,
			//idleEntry,
		]));
		helper_.insert('Heating', 'Is_Closed', ThreadedCodeExecutor(helper_, 'Idle', [
			idleIs_closed,
			//heatingExit,
			//idleExit,
			//idleEntry,
		]));
		helper_.insert('Heating', 'Is_Unknown', ThreadedCodeExecutor(helper_, 'Idle', [
			idleIs_unknown,
			//heatingExit,
			//idleExit,
			//idleEntry,
		]));
		helper_.insert('Heating', 'Stop', ThreadedCodeExecutor(helper_, 'Idle', [
			heatingStop,
			//heatingExit,
			//idleExit,
			//cookingInit,
			//idleEntry,
		]));
		helper_.insert('Heating', 'Time_Expired', ThreadedCodeExecutor(helper_, 'Idle', [
			heatingTime_expired,
			//heatingExit,
			//idleExit,
			//cookingInit,
			//idleEntry,
		]));
		helper_.insert('CheckDoor', 'Start', ThreadedCodeExecutor(helper_, 'CheckDoor', [
			idleStart,
			//checkDoorExit,
			//checkDoorEntry,
		]));
		helper_.insert('CheckDoor', 'Reset', ThreadedCodeExecutor(helper_, 'Idle', [
			idleReset,
			//checkDoorExit,
			//idleExit,
			//cookingInit,
			//idleEntry,
		]));
		helper_.insert('CheckDoor', 'Is_Opened', ThreadedCodeExecutor(helper_, 'Idle', [
			idleIs_opened,
			//checkDoorExit,
			//idleExit,
			//idleEntry,
		]));
		helper_.insert('CheckDoor', 'Is_Closed', ThreadedCodeExecutor(helper_, 'Idle', [
			idleIs_closed,
			//checkDoorExit,
			//idleExit,
			//idleEntry,
		]));
		helper_.insert('CheckDoor', 'Is_Unknown', ThreadedCodeExecutor(helper_, 'Idle', [
			idleIs_unknown,
			//checkDoorExit,
			//idleExit,
			//idleEntry,
		]));
		helper_.insert('CheckDoor', 'Not_Ready', ThreadedCodeExecutor(helper_, 'Idle', [
			checkDoorNot_ready,
			//checkDoorExit,
			//idleExit,
			//cookingInit,
			//idleEntry,
		]));
		helper_.insert('CheckDoor', 'Ready_To_Start', ThreadedCodeExecutor(helper_, 'Heating', [
			checkDoorReady_to_start,
			//checkDoorExit,
			//heatingEntry,
		]));
	}
}
