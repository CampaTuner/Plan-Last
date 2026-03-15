// Inference example
const doubleFunction = (n: number) => n * 2;

// explicit return for exported functions
export function toTitle(s: string): string {
    return `Hello ${s}`
}

// 
function booleanToNumber(flag: boolean): number {
    if (flag) {
        return 1
    } else {
        return 0
    }
}

async function loadCountInfered() {
    return 42
}

loadCountInfered().then(n => console.log(n))