"use strict";
// <T> -> constant T so that only certain shapes are allowed
// <T extends X>
// Key constraints -> <K extends keyof T> -> K must be key of T
// .length
function lenN4(xN4) {
    return xN4.length;
}
// extends { length: number } means T must be a type that has a property called length of type number
console.log(lenN4('34'));
console.log(lenN4(['34', 'hello']));
console.log(lenN4({ length: 34, log: 53 }));
function userN6Extract(arrN4, keyN4) {
    return arrN4.map(item => item[keyN4]);
}
const usersN6 = [
    { id: "1", name: "Rounak", age: 23 },
    { id: "2", name: "Sanam", age: 32 },
];
console.log(userN6Extract(usersN6, "id"));
console.log(userN6Extract(usersN6, "name"));
console.log(userN6Extract(usersN6, "age"));
// 3:00:00
