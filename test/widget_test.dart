// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:ortogonal_regions/door_controller.dart';
import 'package:ortogonal_regions/cooking_controller.dart';
import 'package:ortogonal_regions/door_helper.dart';
import 'package:ortogonal_regions/cooking_helper.dart';
import 'package:ortogonal_regions/state_machines_hub.dart';
import 'package:ortogonal_regions/door_state.dart';
import 'package:ortogonal_regions/door_controller_proxy.dart';

void main() {
  group('All tests', () {
    test('Door_isolateHelper', () async {
      print ('* TEST "Door_isolateHelper" *');
      DoorHelper hsmHelper = DoorHelper();
      expect(hsmHelper.state(), 'Door');
      hsmHelper.init();
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Idle');
      hsmHelper.run('CheckState');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Checking');
      hsmHelper.run('IsUnknown'); //
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Idle');
      hsmHelper.run('CheckState');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Checking');
      hsmHelper.run('IsClose');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Closed');
      hsmHelper.run('Open');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Opened');
      hsmHelper.run('Close');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Closed');
      hsmHelper.run('Reset');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Idle');
      hsmHelper.run('CheckState');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Checking');
      hsmHelper.run('IsOpen');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Opened');
      hsmHelper.run('Close');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Closed');
      hsmHelper.run('Reset');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Idle');
    });

    test('DoorController.init.unknown', () async {
      print ('* TEST "DoorController.init.unknown" *');
      DoorController doorController = DoorController();
      expect(doorController, isNotNull);
      doorController.init();
      await Future.delayed(Duration.zero);
      expect(doorController.stateMachineState(), 'Idle');
    });

    test('DoorController.init.closed', () async {
      print ('* TEST "DoorController.init.closed" *');
      DoorController doorController = DoorController();
      expect(doorController, isNotNull);
      doorController.setDoorState(SMDoorState.close);
      doorController.init();
      await Future.delayed(Duration.zero);
      expect(doorController.stateMachineState(), 'Closed');
      doorController.post('Open');
      await Future.delayed(Duration.zero);
      expect(doorController.stateMachineState(), 'Opened');
    });

    test('DoorController.init.opened', () async {
      print ('* TEST "DoorController.init.opened" *');
      DoorController doorController = DoorController();
      expect(doorController, isNotNull);
      doorController.setDoorState(SMDoorState.open);
      doorController.init();
      await Future.delayed(Duration.zero);
      expect(doorController.stateMachineState(), 'Opened');
      doorController.post('Close');
      await Future.delayed(Duration.zero);
      expect(doorController.stateMachineState(), 'Closed');
    });

    test('Cooking_isolateHelper', () async {
      print ('* TEST "Cooking_isolateHelper" *');
      CookingHelper hsmHelper = CookingHelper();
      expect(hsmHelper.state(), 'Cooking');
      hsmHelper.init();
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Idle');
      hsmHelper.run('Start');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'CheckDoor');
      hsmHelper.run('Not_Ready');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Idle');

      hsmHelper.run('Start');

      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'CheckDoor');
      hsmHelper.run('Ready_To_Start');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Heating');
      hsmHelper.run('Stop');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Idle');

      hsmHelper.run('Start');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'CheckDoor');
      hsmHelper.run('Ready_To_Start');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Heating');
      hsmHelper.run('Time_Expired');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Idle');

      hsmHelper.run('Start');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'CheckDoor');
      hsmHelper.run('Ready_To_Start');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Heating');
      hsmHelper.run('Reset');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Idle');

      hsmHelper.run('Start');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'CheckDoor');
      hsmHelper.run('Ready_To_Start');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Heating');
      hsmHelper.run('Is_Opened');
      await Future.delayed(Duration.zero);
      expect(hsmHelper.state(), 'Idle');
    });

    test('CookingController.init.Time_Expired', () async {
      print ('* TEST "CookingController.init.Time_Expired" *');
      CookingController cookingController = CookingController();
      expect(cookingController, isNotNull);
      cookingController.setHeatingTime(5);
      cookingController.init();
      await Future.delayed(Duration.zero);
      expect(cookingController.stateMachineState(), 'Idle');
      cookingController.post('Start');
      await Future.delayed(Duration.zero);
      expect(cookingController.stateMachineState(), 'CheckDoor');
      cookingController.post('Ready_To_Start');
      await Future.delayed(Duration.zero);
      expect(cookingController.stateMachineState(), 'Heating');
      await Future.delayed(Duration(seconds: 3));
      expect(cookingController.stateMachineState(), 'Heating');
      await Future.delayed(
        Duration(seconds: cookingController.heatingTime() + 1),
      );
      expect(cookingController.stateMachineState(), 'Idle');
    });

    test('CookingController.init.Stop', () async {
      print ('* TEST "CookingController.init.Stop" *');
      CookingController cookingController = CookingController();
      expect(cookingController, isNotNull);
      cookingController.setHeatingTime(5);
      cookingController.init();
      await Future.delayed(Duration.zero);
      expect(cookingController.stateMachineState(), 'Idle');
      cookingController.post('Start');
      await Future.delayed(Duration.zero);
      expect(cookingController.stateMachineState(), 'CheckDoor');
      cookingController.post('Ready_To_Start');
      await Future.delayed(Duration.zero);
      expect(cookingController.stateMachineState(), 'Heating');
      await Future.delayed(Duration(seconds: 2));
      expect(cookingController.stateMachineState(), 'Heating');
      cookingController.stop();
      await Future.delayed(Duration.zero);
      expect(cookingController.stateMachineState(), 'Idle');
    });

    test('CookingController.init.OpenDoor', () async {
      print ('* TEST "CookingController.init.OpenDoo" *');
      CookingController cookingController = CookingController();
      expect(cookingController, isNotNull);
      cookingController.setHeatingTime(5);
      cookingController.init();
      await Future.delayed(Duration.zero);
      expect(cookingController.stateMachineState(), 'Idle');
      cookingController.post('Start');
      await Future.delayed(Duration.zero);
      expect(cookingController.stateMachineState(), 'CheckDoor');
      cookingController.post('Ready_To_Start');
      await Future.delayed(Duration.zero);
      expect(cookingController.stateMachineState(), 'Heating');
      await Future.delayed(Duration(seconds: 2));
      expect(cookingController.stateMachineState(), 'Heating');
      cookingController.post('Is_Opened');
      await Future.delayed(Duration.zero);
      expect(cookingController.stateMachineState(), 'Idle');
    });

    test('hub.door.unknown', () async {
      print ('* TEST "hub.door.unknown" *');
      CookingController cookingController = CookingController();
      expect(cookingController, isNotNull);
      cookingController.setHeatingTime(5);
      DoorController doorController = DoorController();
      expect(doorController, isNotNull);

      StateMachinesHub hub = StateMachinesHub(doorController, cookingController);
      expect(hub, isNotNull);

      hub.init();
      await Future.delayed(Duration.zero);

      expect(doorController.stateMachineState(), 'Idle');
      expect(cookingController.stateMachineState(), 'Idle');

      doorController.setDoorState(SMDoorState.close);
      doorController.post('CheckState');
      await Future.delayed(Duration.zero);
      expect(doorController.stateMachineState(), 'Closed');

      cookingController.start();

      await Future.delayed(Duration.zero);
      expect(cookingController.stateMachineState(), 'Heating');
      await Future.delayed(
        Duration(seconds: cookingController.heatingTime() + 1),
      );
      expect(cookingController.stateMachineState(), 'Idle');

      hub.dispose();

    });

    test('DoorControllerProxy', () async {
      print ('* TEST DoorControllerProxy" *');

      final doorController = DoorControllerProxy(
        onPost2Hub: (event, data) {
          print('DoorControllerProxy: $event, $data');
          //hub.post(event, data); // ваш настоящий hub на главном изоляте
        },
        onStateChanged: (state) {
          print('Door state changed: $state');
        },
      );

      await doorController.start();
      doorController.init();
      await Future.delayed(Duration.zero);
      doorController.post('Open');
// ...
      doorController.dispose();

    });

      /*
    final door = DoorControllerProxy(
  onPost2Hub: (event, data) {
    hub.post(event, data); // ваш настоящий hub на главном изоляте
  },
  onStateChanged: (state) {
    print('Door state changed: $state');
  },
);

await door.start();
door.init();
door.post('Open');
// ...
door.dispose();
     */


  });
}
