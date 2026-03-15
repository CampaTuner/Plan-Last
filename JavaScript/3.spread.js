function sum(name, ...args) { // rest operator
    let sum = 0;
    // for (let i in arguments) {
    //     sum += arguments[i]
    // }

    for (let i in args) {
        sum += args[i]
    }


    console.log(sum);
}

let arr = [20, 30, 30];
// sum("Rounak Basak", ...arr) // spread op

let o1 = {
    name: "Rounak"
}
let o2 = {
    age: 24
}
let o3 = { ...o1, ...o2 }
console.log(o3);
