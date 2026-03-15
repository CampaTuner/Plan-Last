"use strict";
// value -> this OR that
function printId(id) {
    if (typeof id == 'string') {
        console.log(id.toLowerCase());
    }
    else {
        console.log(id.toFixed(2));
    }
}
function describeUser(u) {
    if (u.role === "Admin") {
        console.log(u.permissons);
    }
    else {
        console.log(u.role);
    }
}
function describeUserWithInOperator(u) {
    if ('permissons' in u) {
        console.log(u.role, u.permissons);
    }
    else {
        console.log(u.loyaltyPoints, u.role);
    }
}
// Array of Unions and Union of Arrays
const arrOfUnion = ["a", 1, "b", 23.5];
const unionOfArrs = [1, 3, 4, 6]; // only num[] or str[]
// unionOfArrs.push("a") 
// 1:08:40
