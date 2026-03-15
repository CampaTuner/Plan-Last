// plain function

function func1(a: number, b: number): number {
    return a + b
}

const nums1 = [1, 2, 3]
const doubled = nums1.map(n => n * 2) // (n: number)
console.log(doubled);

// const times = (n) => n * 2;
const times = (n: number) => n * 2; // always prefer to give annotations

type Point = { x: number, y: number }
function distanceFromOrigin(p: Point): number {
    return Math.hypot(p.x, p.y)
}

console.log(distanceFromOrigin({ x: 3, y: 5 }));


// 1:35:10