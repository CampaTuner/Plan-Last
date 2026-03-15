type UserN7 = {
    id: string;
    name: string;
    email?: string; // T['email']
    number: number
}

function getUserN7<T, K extends keyof T>(objN6: T, keyN7: K): T[K] {
    return objN6[keyN7]
}
const userN7: UserN7 = { id: "u1", name: "User A", number: 123456 }
console.log(getUserN7(userN7, "email"));


function setUserPropN7<T, K extends keyof T>(objN7: T, keyN7: K, newVal: T[K]): void {
    objN7[keyN7] = newVal
}

setUserPropN7(userN7, "number", 8945785689)