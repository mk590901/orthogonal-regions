# Orthogonal Regions App for Microwave simulation

The presented application is a free interpretation of the concept of __orthogonal regions__. The system consists of a set of state machines that operate in parallel—remaining relatively independent of one another—while influencing each other, either directly or indirectly, through __events__.

## Application Describe 

A microwave simulation has been chosen as an example. From a logical standpoint, this device can be described by two independent state machines: __"door"__ and  __"cooking"__.  __Cooking__ can only take place when the __door__ is _closed_. Opening the door while the microwave is running causes the cooking process to stop. The door can then be closed to resume the process—either until it reaches its scheduled end time, or until it is stopped again (by opening the door once more or by pressing the __"stop"__ button).

## Door State Machine

Below is a scheme of the __door state machine__. During initialization, the current state of the door sensor is checked, which determines whether the system enters the __'Open'__ or __'Close'__ state. If the door is initially in an __'Unknown'__ (faulty) state, initialization must be performed again, after first setting the sensor state to either __'Opened'__ or __'Closed'__. In the application, this corresponds to the first three buttons. The __'Open'__ and __'Close'__ buttons can be used to open or close the door.

<img width="630" height="765" alt="door_isolate" src="https://github.com/user-attachments/assets/7b490920-3ee6-4c7a-bb3a-610e1516d7c2" />

## Cooking State Machine

This machine is simpler. Upon a __'Start'__ event, the state of the door is checked; if the door is closed, a heating cycle begins, set for a specific duration. Once this time has elapsed — or upon receiving a __'Stop'__ event — the state machine transitions to the 'Idle' state, ready for the next process.

<img width="585" height="675" alt="cooking_isolate" src="https://github.com/user-attachments/assets/4ced86da-13db-45ae-8aab-556c9b4c67e5" />

## Inside App

A brief look at the application architecture: the state machine — along with all its transitions — is automatically generated from a scheme created in a specialized editor. This component acts as a __helper__, containing a pre-generated transition table that defines how the system moves from one state to another in response to specific events, as well as the corresponding transition functions. These functions can be edited to include custom logic — for instance, determining what additional events should be triggered based on external conditions.

A __controller__ serves as the facade for this helper. Controllers are organized within a __hub__, which facilitates interaction between different state machines when necessary. For example, upon receiving an __Open__ event from the door state machine, the hub sends a __Stop__ event to the cooking state machine. Furthermore, the __hub__ tracks the current state of the door as it receives events from the __door state machine__; the __cooking state machine__ can then query the __hub__ to check the __door's status__.

The __Hub__ is an integral part of the singleton __ServiceAdapter__ and is created and initialized when the application loads.
The __GUI__ (specifically, stateless components) interacts with the __Hub__ via __DoorBloc__ and __CookingBloc__.
In other words, the GUI is separated from the business logic — which is instantiated as a singleton — by a layer of __BLoC__ objects.

## GUI. Movie

I should note right away that the GUI follows a minimalist style and isn’t particularly elegant.

https://github.com/user-attachments/assets/3b61c1c4-ac29-4cd3-b413-c005280aa02e

## Notes






