function sumAllNumbers(...xs: number[]): number {
    return xs.reduce((a, b) => a + b, 0)
}

console.log(sumAllNumbers(1, 2, 3, 4, 5));


// tuple rest
function makeRange(...args: [start: number, end: number, step?: number]): number[] {
    const [start, end, step = 1] = args

    const out: number[] = [];
    for (let n = start; n < end; n += step) out.push(n)

    return out
}

console.log(makeRange(1, 5));
console.log(makeRange(2, 10, 2));
// console.log(makeRange(1));



function draw(x: number, y: number) {
    console.log(x, y);
}

const point: Array<number> = [10, 23]
// draw(...point) // not a fixed [number, number]
const pointsFixed = [10, 20] as const // readonly
draw(...pointsFixed)
