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



## Movie

https://github.com/user-attachments/assets/2e9249b1-59bb-4751-a7b1-e978e1b34c08




