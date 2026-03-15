"use strict";
function getUserN7(objN6, keyN7) {
    return objN6[keyN7];
}
const userN7 = { id: "u1", name: "User A", number: 123456 };
console.log(getUserN7(userN7, "email"));
function setUserPropN7(objN7, keyN7, newVal) {
    objN7[keyN7] = newVal;
}
setUserPropN7(userN7, "number", 8945785689);
