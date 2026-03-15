"use strict";
function sumAllNumbers(...xs) {
    return xs.reduce((a, b) => a + b, 0);
}
console.log(sumAllNumbers(1, 2, 3, 4, 5));
// tuple rest
function makeRange(...args) {
    const [start, end, step = 1] = args;
    const out = [];
    for (let n = start; n < end; n += step)
        out.push(n);
    return out;
}
console.log(makeRange(1, 5));
console.log(makeRange(2, 10, 2));
// console.log(makeRange(1));
function draw(x, y) {
    console.log(x, y);
}
const point = [10, 23];
// draw(...point) // not a fixed [number, number]
const pointsFixed = [10, 20]; // readonly
draw(...pointsFixed);
