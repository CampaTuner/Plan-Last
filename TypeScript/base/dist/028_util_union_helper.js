"use strict";
// Exclude<U, V> -> remove from U those member assinable to V
// Extract<U, V> -> Keep from U those members assinable to V
// Nonnullable
function handleEvent1(e) {
    console.log(e);
}
handleEvent1('click'); // keydown is not allowed
function handleEvent2(e) {
    console.log(e);
}
handleEvent2('delete'); // read is not allowed
function sqFunction(num) {
    return num * 2;
}
sqFunction(12);
const newUser = {
    id: 3,
    name: "Rounak",
    password: "pass",
    email: "rounakbasak12@gmail.com"
};
