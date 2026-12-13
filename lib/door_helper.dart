//	Class Door_isolateHelper automatically generated at 2026-11-29 09:13:54
import '../core/q_hsm_helper.dart';
import '../core/threaded_code_executor.dart';
import 'door_controller.dart';
import 'door_controller_isolate.dart';
import 'door_state.dart';

class DoorHelper {
	final QHsmHelper	helper_ = QHsmHelper('Door');
  late DoorController? doorController_ = null;
  late DoorControllerIsolate? doorControllerIsolate_ = null;

	DoorHelper() {
		createHelper();
	}

  void setControllerIsolate(DoorControllerIsolate doorController) {
    doorControllerIsolate_ = doorController;
  }

  void setController(DoorController doorController) {
    doorController_ = doorController;
  }

  void dispose() {
    helper_.dispose();
  }

	//void doorEntry([Object? data]) {
	//}

	//void doorInit([Object? data]) {
	//}

	//void idleEntry([Object? data]) {
	//}

	void idleCheckstate([Object? data]) {
    if (doorController_ == null) {
      return;
    }
    if (doorController_?.doorState() == SMDoorState.unknown) {
      helper_.post('IsUnknown');
    }
    else
    if (doorController_?.doorState() == SMDoorState.close) {
      helper_.post('IsClose');
    }
    else
    if (doorController_?.doorState() == SMDoorState.open) {
      helper_.post('IsOpen');
    }
    doorController_?.post2Hub('state', doorController_?.doorState());
  }

	//void checkingEntry([Object? data]) {
	//}

	void idleReset([Object? data]) {
	}

	//void idleExit([Object? data]) {
	//}

	//void openedExit([Object? data]) {
	//}

	void openedClose([Object? data]) {
    if (doorController_ == null) {
      return;
    }
    doorController_?.setDoorState(SMDoorState.close);
	}

	//void closedEntry([Object? data]) {
	//}

	//void closedExit([Object? data]) {
	//}

	void closedOpen([Object? data]) {
    if (doorController_ == null) {
      return;
    }
    doorController_?.setDoorState(SMDoorState.open);
	}

	//void openedEntry([Object? data]) {
	//}

	//void checkingExit([Object? data]) {
	//}

	void checkingIsopen([Object? data]) {
	}

	void checkingIsclose([Object? data]) {
	}

	void checkingIsunknown([Object? data]) {
	}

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
		helper_.insert('Door', 'init', ThreadedCodeExecutor(helper_, 'Idle', [
			//doorEntry,
			//doorInit,
			//idleEntry,
		]));
		helper_.insert('Idle', 'CheckState', ThreadedCodeExecutor(helper_, 'Checking', [
			idleCheckstate,
			//checkingEntry,
		]));
		helper_.insert('Idle', 'Reset', ThreadedCodeExecutor(helper_, 'Idle', [
			idleReset,
			//idleExit,
			//doorInit,
			//idleEntry,
		]));
		helper_.insert('Opened', 'CheckState', ThreadedCodeExecutor(helper_, 'Checking', [
			idleCheckstate,
			//openedExit,
			//checkingEntry,
		]));
		helper_.insert('Opened', 'Reset', ThreadedCodeExecutor(helper_, 'Idle', [
			idleReset,
			//openedExit,
			//idleExit,
			//doorInit,
			//idleEntry,
		]));
		helper_.insert('Opened', 'Close', ThreadedCodeExecutor(helper_, 'Closed', [
			openedClose,
			//openedExit,
			//closedEntry,
		]));
		helper_.insert('Closed', 'CheckState', ThreadedCodeExecutor(helper_, 'Checking', [
			idleCheckstate,
			//closedExit,
			//checkingEntry,
		]));
		helper_.insert('Closed', 'Reset', ThreadedCodeExecutor(helper_, 'Idle', [
			idleReset,
			//closedExit,
			//idleExit,
			//doorInit,
			//idleEntry,
		]));
		helper_.insert('Closed', 'Open', ThreadedCodeExecutor(helper_, 'Opened', [
			closedOpen,
			//closedExit,
			//openedEntry,
		]));
		helper_.insert('Checking', 'CheckState', ThreadedCodeExecutor(helper_, 'Checking', [
			idleCheckstate,
			//checkingExit,
			//checkingEntry,
		]));
		helper_.insert('Checking', 'Reset', ThreadedCodeExecutor(helper_, 'Idle', [
			idleReset,
			//checkingExit,
			//idleExit,
			//doorInit,
			//idleEntry,
		]));
		helper_.insert('Checking', 'IsOpen', ThreadedCodeExecutor(helper_, 'Opened', [
			checkingIsopen,
			//checkingExit,
			//openedEntry,
		]));
		helper_.insert('Checking', 'IsClose', ThreadedCodeExecutor(helper_, 'Closed', [
			checkingIsclose,
			//checkingExit,
			//closedEntry,
		]));
		helper_.insert('Checking', 'IsUnknown', ThreadedCodeExecutor(helper_, 'Idle', [
			checkingIsunknown,
			//checkingExit,
			//idleExit,
			//doorInit,
			//idleEntry,
		]));
	}
}
