
// Promise<T>
// nested Promise<Promise<T>>
// Thenables -> .then

// Awaited<T>

type Promise1 = Awaited<Promise<number>> // number
type Promise2 = Awaited<Promise<Promise<string>>>
type Awaited1 = Awaited<string> // string

type PromiseUnionExample = Awaited<Promise<string | number>>

async function fetchCount() {
    return 42 as const
}

type ResolvedFetchCountValue = Awaited<ReturnType<typeof fetchCount>>

async function getData() {
    return Promise.all([
        Promise.resolve(1 as const),
        Promise.resolve("x" as const)
    ] as const)
}

type DataTupleWithPromise = Awaited<ReturnType<typeof getData>> // [1, "x"]


// ---------------------------------------------
const first = (): Promise<string> => {
    // return Promise.resolve("Hello");
    return new Promise((resolve) => {
        resolve("Hello");
    });
};

// async function main() {
//     let res = await first()
//     console.log(res);
// }

// main()

type FirstResult = Awaited<ReturnType<typeof first>>;

async function main() {
    const res: FirstResult = await first();
    console.log(res);
}

// main();


// ---------------------------------------------------



// First, define the User type
interface User245 {
    id: number;
    firstName: string;
    email: string;
    age: number;
}

// Generic function that can fetch any type with an id
const fetchUserById = async <T extends { id: number }>(id: number): Promise<T> => {
    try {
        const response = await fetch(`https://dummyjson.com/users/${id}`);
        if (!response.ok) {
            throw new Error("User not found");
        }
        const data: T = await response.json();
        return data;
    } catch (error) {
        console.error("Error fetching user:", error);
        throw error;
    }
};

// Using Awaited with ReturnType to get the resolved type
type FetchUserResult = Awaited<ReturnType<typeof fetchUserById<User245>>>;

async function main23() {
    try {
        // Call with explicit User type
        const user: FetchUserResult = await fetchUserById<User245>(1);
        console.log(user);
    } catch (error) {
        console.error("Failed to fetch user:", error);
    }
}

// main23();

// -------------------------------------
// Library code you don't control
function getDataFromLibrary(): Promise<{ id: number, name: string }> {
    // Some third-party code
    return Promise.resolve({ id: 1, name: "John" });
}

type DataFromLib = Awaited<ReturnType<typeof getDataFromLibrary>>;
// { id: number, name: string } ✅ Unwrapped!

// Now you can use it for non-promise variables
const staticData: DataFromLib = { id: 2, name: "Jane" }; // ✅ Works
console.log(staticData);








