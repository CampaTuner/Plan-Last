let username : string = "Rounak";
let age : number = 40;
let isCreator : boolean = false;

const big: bigint = 2n ** 63n - 2n;
// Operator '+' cannot be applied to types 'bigint' and 'number'.
// const mixed = big + age;

const TOKEN : unique symbol = Symbol('My_TOKEN')

function yearsToDay(years : number): number{
    return years * 365
}

// console.log(username.toFixed(2));


console.log(username.toLowerCase());
console.log(yearsToDay(2));





