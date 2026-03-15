"use strict";
// ReturnType<F>
// Parameters<F>
// InstanceType<Ctor>
// ConstructorParameters<C>
function ExtractUserInfo(id, IsExtraInfo = false) {
    return {
        id,
        name: "Rounak",
        log: IsExtraInfo ? "Details" : undefined
    };
}
const argsInfo = ["u1", true];
const resultInfo = ExtractUserInfo(...argsInfo);
console.log(resultInfo);
class PersonN1 {
    name;
    age;
    constructor(name, age) {
        this.name = name;
        this.age = age;
    }
    greet() {
        return `Hi I am this -> ${this.name}`;
    }
}
const resInfo1 = ["sangam", 12];
const abc = new PersonN1(...resInfo1);
console.log(abc.greet());
// ------------------------------------
// ReturnType<F> - "What does this function return?"
//      Example 1: Simple function
function add(a, b) {
    return a + b;
}
let ans1 = add(2, 5);
//      Example 2: Async function
async function fetchUser() {
    return { id: 1, name: "John", age: 30 };
}
//      Example 3: Arrow function
const getUser = (id) => ({
    id,
    name: "Rounak"
});
// 
