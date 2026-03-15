
// typeOf for premitives
function describeTypeOf(x: unknown) {
    if (typeof x === 'string') {
        return 'string'
    }
    if (typeof x === 'number') {
        return 'number'
    }
    if (typeof x === 'boolean') {
        return 'boolean'
    }
    if (typeof x === 'bigint') {
        return 'bigint'
    }
    if (typeof x === 'symbol') {
        return 'symbol'
    }
    if (typeof x === 'function') {
        return 'function'
    }
    if (typeof x === 'undefined') {
        return 'undefined'
    }
    if (x === null) {
        return null
    }
    if (typeof x === 'object') {
        return 'object'
    }
}
console.log(describeTypeOf('hi'));
console.log(describeTypeOf(2));
console.log(describeTypeOf(true));
console.log(describeTypeOf(BigInt(34242342)));
console.log(describeTypeOf(Symbol('sangam')));
console.log(describeTypeOf(undefined));
console.log(describeTypeOf(() => { }));
console.log(describeTypeOf(null));
console.log(describeTypeOf({}));


function info(z: unknown) {
    if (Array.isArray(z)) {
        return z
    }
    if (z instanceof Date) {
        return new Date()
    }
    if (z instanceof Error) {
        return new Error('oops! Error occured')
    }
    return 'other'
}
console.log(info([1, 2, 3, 4, 5]));
// → [1, 2, 3, 4, 5]

console.log(info(new Date()));
// → current date-time

console.log(info(new Error('oops! Error occured')));
// → Error: oops! Error occured

console.log(info({ x: 1 }));
// → "other"

