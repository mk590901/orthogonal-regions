# Orthogonal Regions App for Microwave simulation

The presented application is a free interpretation of the concept of __orthogonal regions__. The system consists of a set of state machines that operate in parallel—remaining relatively independent of one another—while influencing each other, either directly or indirectly, through __events__.

## Application Describe 

A microwave simulation has been chosen as an example. From a logical standpoint, this device can be described by two independent state machines: __"door"__ and  __"cooking"__.  __Cooking__ can only take place when the __door__ is _closed_. Opening the door while the microwave is running causes the cooking process to stop. The door can then be closed to resume the process—either until it reaches its scheduled end time, or until it is stopped again (by opening the door once more or by pressing the __"stop"__ button).

## Door State Machine



<img width="630" height="765" alt="door_isolate" src="https://github.com/user-attachments/assets/7b490920-3ee6-4c7a-bb3a-610e1516d7c2" />

## Cooking State Machine

<img width="585" height="675" alt="cooking_isolate" src="https://github.com/user-attachments/assets/4ced86da-13db-45ae-8aab-556c9b4c67e5" />


## Movie

https://github.com/user-attachments/assets/2e9249b1-59bb-4751-a7b1-e978e1b34c08




