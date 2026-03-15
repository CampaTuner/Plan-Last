"use strict";
let username = "Rounak";
let age = 40;
let isCreator = false;
const big = 2n ** 63n - 2n;
// Operator '+' cannot be applied to types 'bigint' and 'number'.
// const mixed = big + age;
const TOKEN = Symbol('My_TOKEN');
function yearsToDay(years) {
    return years * 365;
}
console.log(username.toLowerCase());
console.log(yearsToDay(2));
