// Array Destructuring
let user = ["Rounak", , "Kolkata", ['Male', 25000]]

let [name, age = 24, city, [gender, salary]] = user
console.log(name, age, city, gender, salary);

// let [name, ...args] = user
// console.log(name, args);

function user2([name, age = 25, city]) { // using function
    console.log(name, age, city);
}
user2(["Rounak", , "Kolkata"])


// object destructuring
let details = {
    name: "Rounak Basak",
    company: "Euphoria GenX",
    sal: 24000
}
//let { name: fullName, , sal } = details | this is not possible as array
let { name: fullName, company, sal } = details
console.log(fullName, company, sal);





