

// ReturnType<F>
// Parameters<F>
// InstanceType<Ctor>
// ConstructorParameters<C>

function ExtractUserInfo(id: string, IsExtraInfo: boolean = false) {
    return {
        id,
        name: "Rounak",
        log: IsExtraInfo ? "Details" : (undefined as string | undefined)
    }
}

type GetUserReturnInfo = ReturnType<typeof ExtractUserInfo>
type GetUserParamsInfo = Parameters<typeof ExtractUserInfo>

const argsInfo: GetUserParamsInfo = ["u1", true]
const resultInfo: GetUserReturnInfo = ExtractUserInfo(...argsInfo)

console.log(resultInfo);


class PersonN1 {
    constructor(public name: string, public age: number) { }

    greet() {
        return `Hi I am this -> ${this.name}`
    }
}

type PersonInstanceN1 = InstanceType<typeof PersonN1>
type PersonConstructorArgsN1 = ConstructorParameters<typeof PersonN1>

const resInfo1: PersonConstructorArgsN1 = ["sangam", 12]
const abc: PersonInstanceN1 = new PersonN1(...resInfo1)

console.log(abc.greet());


// ------------------------------------
// ReturnType<F> - "What does this function return?"
//      Example 1: Simple function
function add(a: number, b: number): number {
    return a + b
}

type AddResult = ReturnType<typeof add>
let ans1: AddResult = add(2, 5)

//      Example 2: Async function
async function fetchUser() {
    return { id: 1, name: "John", age: 30 };
}

type FetchType = ReturnType<typeof fetchUser>
type AwaitedFetchType = Awaited<FetchType>

//      Example 3: Arrow function
const getUser = (id: number) => ({
    id,
    name: "Rounak"
})

type UserType = ReturnType<typeof getUser>


// 






