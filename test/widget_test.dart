// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
// import 'package:parser_hsm_2/operators.dart';
import 'package:ortogonal_regions/door_controller.dart';
import 'package:ortogonal_regions/door_isolate_helper.dart';
// import 'package:parser_hsm_2/compiler_infix_postfix.dart';
// import 'package:parser_hsm_2/tokens/tokens.dart';

void main(){
  test('Door_isolateHelper', ()  async  {
    Door_isolateHelper hsmHelper = Door_isolateHelper();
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

  test('DoorController', () async {
    DoorController doorController = DoorController();
    expect(doorController,isNotNull);
    await Future.delayed(Duration.zero);
    expect(doorController.stateMachineState(), 'Checking');


   });

}

