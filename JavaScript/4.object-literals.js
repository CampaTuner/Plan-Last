let name = "Rounak"
let a = "age"
let m = "marks"

let obj = {
    name, //
    [a]: 34, // use variable as a property name
    ["my_" + m]: 99,
    details: function () {
        return `${this.name}'s age is ${this.age}. Marks is ${this['my_marks']}`
    },
    show() { // new function syntax
        return `${this.name}'s age is ${this.age}. Marks is ${this['my_marks']}`
    },
    'say hello'() { 
        return `hello`
    }
}
console.log(obj);
console.log(obj.details());
console.log(obj.show());
console.log(obj['show']()); // new function Call technique
console.log(obj['say hello']());


