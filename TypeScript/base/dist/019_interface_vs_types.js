"use strict";
// interface -> best for object shapes that you expect to extend
// support declaration mergin (can redeclare) 
// types -> more general -> objects, unions, intersection, function
// can no be reopened -> no merging
const boxDemo = { width: 10, height: 30 };
// type Bag = { color: string }
// cann't redeclare type alias name
