
// strictNullCheck
let title: string = "intro";
// title = undefined;


let subtitle: string | undefined = "this is substring";
subtitle = undefined;

// void: function does'nt return a useful value
function log(msg: string): void {
    console.log(msg);
}

// never - never returns any value in any time
function fail(msg: string): never {
    throw new Error(msg)
}

// DO NOT USE ANY -> TRY TO IGNORE AS MUCH AS POSSIBLE
const value: any = JSON.parse('{"x":1}')
// console.log(value.y.toFixed(2)); // this compiles but can breaks/explode at runtime



