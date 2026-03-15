"use strict";
// strictNullCheck
let title = "intro";
// title = undefined;
let subtitle = "this is substring";
subtitle = undefined;
// void: function does'nt return a useful value
function log(msg) {
    console.log(msg);
}
// never returns
function fail(msg) {
    throw new Error(msg);
}
// DO NOT USE ANY -> TRY TO IGNORE AS MUCH AS POSSIBLE
const value = JSON.parse('{"x":1}');
// console.log(value.y.toFixed(2)); // this compiles but can breaks/explode at runtime
