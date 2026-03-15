"use strict";
// plain function
function func1(a, b) {
    return a + b;
}
const nums1 = [1, 2, 3];
const doubled = nums1.map(n => n * 2); // (n: number)
console.log(doubled);
// const times = (n) => n * 2;
const times = (n) => n * 2; // always prefer to give annotations
function distanceFromOrigin(p) {
    return Math.hypot(p.x, p.y);
}
console.log(distanceFromOrigin({ x: 3, y: 5 }));
// 1:35:10
