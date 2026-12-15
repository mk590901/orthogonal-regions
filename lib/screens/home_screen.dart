import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';
import '../../blocs/door_bloc.dart';
import '../../blocs/theme_cubit.dart';
import '../../blocs/cooking_bloc.dart';
import '../../gui_adapter/service_adapter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        debugPrint('******* onPopInvoked($didPop) *******');
        if (didPop) {
          return;
        }
        final dialogResult = await showAppExitDialog(context);
        await reaction(dialogResult, context);
      },
      child: Scaffold(

        appBar: AppBar(
          title: const Text('Microwave Simulator'),
          leading: IconButton(
            icon: Icon(Icons.brightness_6, size: 20.sp),
            tooltip: 'Switch theme',
            padding: EdgeInsets.only(top: 10.sp),
            constraints: const BoxConstraints(),
            onPressed: () => context.read<ThemeCubit>().toggleTheme(),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.all(16.sp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildPanel(
                title: 'Door State',
                child: BlocBuilder<DoorBloc, DoorState>(
                  builder: (context, state) {
                    return Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: DoorStatus.values.map((status) {
                        final isSelected = state.status == status;
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isSelected
                                ? Theme.of(context).colorScheme.primary
                                : null,
                            foregroundColor: isSelected ? Colors.white : null,
                          ),
                          onPressed: () {
                            print('onPressed->[$status]');
                            context.read<DoorBloc>().add(SetDoorStatus(status));
                          },
                          child: Text(_doorStatusLabel(status)),
                        );
                      }).toList(),
                    );
                  },
                ),
              ),

              SizedBox(height: 16.sp),

              _buildPanel(
                title: 'Door Actions',
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        context.read<DoorBloc>().add(OpenDoor());
                      },
                      child: const Text('Open'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        context.read<DoorBloc>().add(CloseDoor());
                      },
                      child: const Text('Close'),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16.sp),

              _buildPanel(
                title: 'Cooking',
                child: BlocBuilder<CookingBloc, CookingState>(
                  builder: (context, state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Status: ${_cookingStatusLabel(state.status)}'),
                        SizedBox(height: 8.sp),
                        Text('Remains: ${state.remainingSeconds} s'),
                        SizedBox(height: 16.sp),
                        LinearProgressIndicator(
                          value: state.progress,
                          minHeight: 8,
                        ),
                      ],
                    );
                  },
                ),
              ),

              SizedBox(height: 16.sp),

              _buildPanel(
                title: 'Cooking Actions',
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        context.read<CookingBloc>().add(StartCooking(
                            durationSeconds: ServiceAdapter.instance()?.heatingTime()??60));
                      },
                      child: const Text('Start'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        context.read<CookingBloc>().add(StopCooking());
                      },
                      child: const Text('Stop'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

/*
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Microwave Simulator'),
        leading: IconButton(
          icon: Icon(Icons.brightness_6, size: 20.sp),
          tooltip: 'Switch theme',
          padding: EdgeInsets.only(top: 10.sp),
          constraints: const BoxConstraints(),
          onPressed: () => context.read<ThemeCubit>().toggleTheme(),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildPanel(
              title: 'Door State',
              child: BlocBuilder<DoorBloc, DoorState>(
                builder: (context, state) {
                  return Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: DoorStatus.values.map((status) {
                      final isSelected = state.status == status;
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : null,
                          foregroundColor: isSelected ? Colors.white : null,
                        ),
                        onPressed: () {
                          print('onPressed->[$status]');
                          context.read<DoorBloc>().add(SetDoorStatus(status));
                        },
                        child: Text(_doorStatusLabel(status)),
                      );
                    }).toList(),
                  );
                },
              ),
            ),

            SizedBox(height: 16.sp),

            _buildPanel(
              title: 'Door Actions',
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      context.read<DoorBloc>().add(OpenDoor());
                    },
                    child: const Text('Open'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      context.read<DoorBloc>().add(CloseDoor());
                    },
                    child: const Text('Close'),
                  ),
                ],
              ),
            ),

            SizedBox(height: 16.sp),

            _buildPanel(
              title: 'Cooking',
              child: BlocBuilder<CookingBloc, CookingState>(
                builder: (context, state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Status: ${_cookingStatusLabel(state.status)}'),
                      SizedBox(height: 8.sp),
                      Text('Remains: ${state.remainingSeconds} s'),
                      SizedBox(height: 8.sp),
                      LinearProgressIndicator(
                        value: state.progress,
                        minHeight: 8,
                      ),
                    ],
                  );
                },
              ),
            ),

            SizedBox(height: 16.sp),

            _buildPanel(
              title: 'Cooking Actions',
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      context.read<CookingBloc>().add(StartCooking(
                          durationSeconds: ServiceAdapter.instance()?.heatingTime()??60));
                    },
                    child: const Text('Start'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      context.read<CookingBloc>().add(StopCooking());
                    },
                    child: const Text('Stop'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
*/
  Widget _buildPanel({required String title, required Widget child}) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(12.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.sp),
            child,
          ],
        ),
      ),
    );
  }

  String _doorStatusLabel(DoorStatus status) {
    switch (status) {
      case DoorStatus.unknown:
        return 'Unknown';
      case DoorStatus.closed:
        return 'Closed';
      case DoorStatus.opened:
        return 'Opened';
    }
  }

  String _cookingStatusLabel(CookingStatus status) {
    switch (status) {
      case CookingStatus.idle:
        return 'Idle';
      case CookingStatus.heatingStart:
        return 'Heating Start';
      case CookingStatus.heating:
        return 'Heating';
      case CookingStatus.completed:
        return 'Heating Completed';
    }
  }
}

Future<String?> showAppExitDialog(BuildContext context) {
  return showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(
        'Close App',
        style: TextStyle(fontSize: 20.sp, /*color: Colors.blueAccent*/),
      ),
      content: Text(
        'Are you sure exit app?',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 18.sp, /*fontStyle: FontStyle.italic*/),
      ),
      actions: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0.sp),
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context, 'ignore'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(32.sp, 24.sp),
                    textStyle: TextStyle(fontSize: 16.sp),
                  ),
                  child: Text('No'),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0.sp),
                child: ElevatedButton(
                  onPressed: () {
                    ServiceAdapter.instance()?.hub().dispose();
                    Navigator.pop(context, 'exit');
                    },
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(32.sp, 24.sp),
                    textStyle: TextStyle(fontSize: 16.sp),
                  ),
                  child: Text('Yes'),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Future<void> reaction(String? result, BuildContext context) async {
  if (!context.mounted) {
    return;
  }
  if (result == 'close') {
    await SystemNavigator.pop();
  } else if (result == 'exit') {
    if (context.mounted) {
      print("context.read<AppBloc>().add(StopService())");
    } else {
      print("No mounted");
    }
    await SystemNavigator.pop();
  }
}


