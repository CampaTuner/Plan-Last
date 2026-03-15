// A tuple is a fixed-length array where each position has a specific type.
// (string | number)[] not same
// optional tuples


const userEntry: [string, number] = ['sangam', 29]
type ResponseRow = [status: number, message?: string]
type ParamsType = [a: number, b: number]

const r1: ResponseRow = [34]
const r2: ParamsType = [1, 3]

// readonly tuples
const corners: readonly [number, number] = [0, 0]