// goal -> understand when to let typescript infer type
// ts knows js very well
// when ts will writes the types / u r going to write

let count = 0; // ts sees number | inferred as: number
const site = "ron.com" // ts sees the exact literal "ron.com" | inferred as: string
let scores:(number|string)[]= [10, 20, 40] // inferred as: number[]

// Type annotation = you manually write the type.
// over annotation is'nt bad -> hust noisy

export function add(a: number, b: number): number {
    return a + b;
}

// console.log(add("5", 2));


// you should also annotate when type is not abvious

let maybe: string | number;
maybe = Math.random() > 0.5 ? "test" : 10
console.log(maybe);
