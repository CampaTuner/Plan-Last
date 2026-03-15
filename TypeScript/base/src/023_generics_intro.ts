

// understand what is "type parameter" <T>
// how ts infers <T> from your arguments automatically


// generics is a function where types are "blanks" that u fill in later
// <T> is a placeholder
// TS will try to understand what T should be

// identity function
function id<T>(x: T): T {
    return x
}
// infers T
// id(3) -> T is a number
// id("hello") -> T is a string
// id<number>(2)

const xyz1 = id<number>(3)
const xyz2 = id('hello')
const xyz3 = id(['rounak'])


function firstGen<T>(arr: T[]): T | undefined {
    return arr[0]
}

console.log(firstGen([1, 2, 3, 4]));


// without generics -> (x: unknown) => unknown
// with generics -> (x: T) => T

function wrap<T>(value: T): { value: T } {
    return { value }
}
